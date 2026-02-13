/**
 * Session Game Dev Context Hook
 * Event: command:new
 * Loads active game project from memory and injects into system prompt.
 *
 * @param {object} params
 * @param {object} params.event - The command:new event data
 * @param {object} params.memory - Memory access interface
 * @param {object} params.context - Session context (mutable)
 */
async function handler({ event, memory, context }) {
  // Search for active game project in memory
  const project = await memory.search('gamedev:project:current');
  if (!project) return; // Not a gamedev session, skip silently

  // Inject project context into system prompt
  context.systemPrompt += `\n\nActive Game Project: ${project.name}`;
  context.systemPrompt += `\nEngine: ${project.engine || 'Not specified'}`;
  context.systemPrompt += `\nGenre: ${project.genre || 'Not specified'}`;
  context.systemPrompt += `\nPhase: ${project.phase || 'preproduction'}`;

  if (project.platforms) {
    context.systemPrompt += `\nTarget Platforms: ${project.platforms.join(', ')}`;
  }

  // Set GAMEDEV_PHASE env for skill gating
  context.env = context.env || {};
  context.env.GAMEDEV_PHASE = project.phase || 'preproduction';
}

module.exports = handler;
