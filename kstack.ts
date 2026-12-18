import { readFileSync, realpathSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import type { ExtensionAPI } from '@oh-my-pi/pi-coding-agent';

const root = dirname(realpathSync(fileURLToPath(import.meta.url)));
const skills = {
  challenge: 'Test a proposal; use --deep for independent criticism',
  drift: 'Compare designs and READMEs with current implementation',
  investigate: 'Separate competing explanations for a failure',
  simplify: 'Remove complexity while preserving behavior',
  harden: 'Exercise failure windows and protect an invariant',
  arena: 'Compare independent solutions to one task',
  constraints: 'Set measurable quality floors',
  'create-verification-skill': 'Build a project-specific verification workflow',
  eval: 'Compare a change against a control',
  'improve-codebase-architecture': 'Review the cost of changing the codebase',
  retro: 'Find improvements from local session history',
  'visual-parity': 'Compare rendered states with a reference',
  wayfinder: 'Map decisions across sessions',
  why: 'Reconstruct a decision from local history',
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
