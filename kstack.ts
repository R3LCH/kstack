import { readFileSync, realpathSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import type { ExtensionAPI } from '@oh-my-pi/pi-coding-agent';

const root = dirname(realpathSync(fileURLToPath(import.meta.url)));
const skills = {
  challenge: 'Test a proposal against the actual goal',
  investigate: 'Separate competing explanations for a failure',
  simplify: 'Remove complexity while preserving behavior',
  harden: 'Exercise failure windows and protect an invariant',
};

export default function kstack(pi: ExtensionAPI) {
  for (const [name, description] of Object.entries(skills)) {
    pi.registerCommand(name, {
      description,
      async handler(args, ctx) {
        if (!ctx.isIdle()) return ctx.ui.notify('Wait for the current turn to finish.', 'warning');
        const skill = readFileSync(join(root, 'skills', name, 'SKILL.md'), 'utf8');
        await pi.sendUserMessage(`User explicitly invoked /${name}.\n${skill}\nTarget: ${args || 'Use the current conversation.'}`);
      },
    });
  }
}
