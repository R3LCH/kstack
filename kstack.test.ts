import { expect, test } from 'bun:test';
import { readFileSync } from 'node:fs';
import kstack from './kstack.ts';

const names = ['challenge', 'investigate', 'simplify', 'harden'];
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
  const links = [...readme.matchAll(/\[`\/(\w+)`\]\(([^)]+)\)/g)];
  expect(links.map(match => match[1]).sort()).toEqual([...names].sort());
  for (const [, name, path] of links) {
    const skill = readFileSync(new URL(path, import.meta.url), 'utf8');
    expect(skill.split('\n')[1]).toBe(`name: ${name}`);
  }
});
