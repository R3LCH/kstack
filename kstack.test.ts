import { expect, test } from 'bun:test';
import { spawnSync } from 'node:child_process';
import { mkdtempSync, readFileSync, readdirSync, rmSync, writeFileSync, mkdirSync, symlinkSync, realpathSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import kstack from './kstack.ts';

const names = [
  'challenge', 'investigate', 'simplify', 'harden', 'arena', 'constraints',
  'create-verification-skill', 'eval', 'improve-codebase-architecture',
  'retro', 'visual-parity', 'wayfinder', 'why',
];
for (const name of names) {
  test(name, async () => {
    const commands = new Map();
    const messages: string[] = [];
    kstack({
      registerCommand: (key: string, value: unknown) => commands.set(key, value),
      sendUserMessage: async (message: string) => { messages.push(message); },
    } as unknown as Parameters<typeof kstack>[0]);
    const run = commands.get(name).handler;
    await run('other turn', { isIdle: () => false, ui: { notify: () => {} } });
    expect(messages).toEqual([]);
    const target = 'review only\nworker: retry / timeout';
    await run(target, { isIdle: () => true });
    expect(messages).toHaveLength(1);
    expect(messages[0]).toEndWith(target);
    for (const candidate of names) {
      expect(messages[0].includes(`name: ${candidate}\n`)).toBe(candidate === name);
    }
  });
}

test('publish', () => {
  const readme = readFileSync(new URL('./README.md', import.meta.url), 'utf8');
  const links = [...readme.matchAll(/\[`\/?([\w-]+)`\]\((skills\/[^)]+)\)/g)];
  const bundled = readdirSync(join(import.meta.dir, 'skills')).sort();
  expect(links.map(match => match[1]).sort()).toEqual(bundled);
  for (const [, name, path] of links) {
    const skill = readFileSync(new URL(path, import.meta.url), 'utf8');
    expect(skill.split('---')[1]).toContain(`name: ${name}\n`);
    expect(skill.includes('disable-model-invocation: true')).toBe(names.includes(name));
  }

  const home = mkdtempSync(join(tmpdir(), 'kstack-'));
  try {
    const existing = join(home, '.omp/agent/skills/retro');
    mkdirSync(existing, { recursive: true });
    writeFileSync(join(existing, 'SKILL.md'), 'custom');
    for (let i = 0; i < 2; i++) {
      execFileSync('bash', [join(import.meta.dir, 'install.sh')], { env: { ...process.env, KSTACK_DEST: join(home, '.omp') } });
    }
    const isolated = join(home, 'unavailable');
    const bin = join(home, 'bin');
    mkdirSync(bin);
    symlinkSync(Bun.which('dirname')!, join(bin, 'dirname'));
    expect(() => execFileSync('/bin/bash', [join(import.meta.dir, 'install.sh'), '--all'], {
      env: { PATH: bin, HOME: home, KSTACK_DEST: isolated }, stdio: 'pipe',
    })).toThrow(/Install jq/);
    const extension = join(home, '.omp/agent/extensions/kstack.ts');
    expect(realpathSync(extension)).toBe(join(import.meta.dir, 'kstack.ts'));
    const dangling = join(home, '.omp/agent/skills/arena');
    rmSync(dangling);
    symlinkSync(join(home, 'missing'), dangling);
    expect(() => execFileSync('bash', [join(import.meta.dir, 'install.sh')], {
      env: { ...process.env, KSTACK_DEST: join(home, '.omp') }, stdio: 'pipe',
    })).toThrow(/Unreadable skill.*arena/);
    rmSync(dangling);
    symlinkSync(join(import.meta.dir, 'skills/arena'), dangling);
    const watcher = join(home, '.omp/agent/skills/babysit-pr/scripts/pr-wait');
    for (const truncated of [false, true]) {
      const result = spawnSync('python3', ['-c', `
import runpy, sys
module = runpy.run_path(sys.argv[1])
lock = module['lock']('example/project', 1)
Watcher = module['Watcher']
w = Watcher('example/project', 1, 'ready', 5)
w.required = {'ci'}
w.fetch_checks = lambda: {name: {'bucket':'pass','link':'','description':''} for name in ['ci','greptile']}
w.fetch_pr = lambda: dict(state='OPEN', viewer='tester', headRefOid='abcdef12345',
    baseRefName='main', mergeStateStatus='CLEAN', author={'login':'author'},
    comments={'nodes':[]}, reviews={'nodes':[]},
    reviewThreads={'pageInfo':{'hasPreviousPage':sys.argv[2]=='true'},'nodes':[]})
w.poll()
w.poll()
sys.exit(3)
`, watcher, String(truncated)], { env: { ...process.env, HOME: home }, encoding: 'utf8' });
      expect(result.stdout + result.stderr).toContain(truncated ? 'more than 100 review threads' : 'ready on');
      expect(result.status).toBe(truncated ? 1 : 0);
    }
    rmSync(extension);
    symlinkSync(join(home, 'stale'), extension);
    expect(() => execFileSync('bash', [join(import.meta.dir, 'install.sh')], {
      env: { ...process.env, KSTACK_DEST: join(home, '.omp') }, stdio: 'pipe',
    })).toThrow(/Conflicting/);
    expect(readdirSync(home)).not.toContain('unavailable');
    expect(bundled).toEqual([...names, 'agent-desktop', 'babysit-pr', 'catch-up',
      'diagnosing-bugs', 'file-pr', 'full-send', 'full-stop', 'leaving-pr-comments',
      'modernize', 'observability-and-instrumentation', 'takeover', 'zen-browser'].sort());
    execFileSync(join(home, '.omp/agent/skills/babysit-pr/scripts/pr-wait'), ['--help']);
    const ref = join(home, '.omp/agent/skills/improve-codebase-architecture/codebase-design.md');
    expect(readFileSync(ref, 'utf8')).toContain('Codebase design');
    for (const name of bundled) {
      const actual = readFileSync(join(home, '.omp/agent/skills', name, 'SKILL.md'), 'utf8');
      expect(actual).toBe(name === 'retro' ? 'custom' : readFileSync(join(import.meta.dir, 'skills', name, 'SKILL.md'), 'utf8'));
    }
  } finally {
    rmSync(home, { recursive: true, force: true });
  }
});
