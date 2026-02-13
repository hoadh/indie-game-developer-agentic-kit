/**
 * Milestone Logger Hook
 * Event: command:stop
 * Summarizes session achievements and logs to progress memory.
 *
 * @param {object} params
 * @param {object} params.event - The command:stop event data
 * @param {object} params.memory - Memory access interface
 * @param {object} params.context - Session context
 */
async function handler({ event, memory, context }) {
  // Only log gamedev sessions
  const phase = context?.env?.GAMEDEV_PHASE;
  if (!phase) return;

  // Skip trivial sessions (fewer than 3 exchanges)
  const exchangeCount = event?.session?.exchangeCount || 0;
  if (exchangeCount < 3) return;

  // Build session summary from event data
  const summary = {
    date: new Date().toISOString(),
    phase: phase,
    duration: event?.session?.duration || 0,
    exchanges: exchangeCount,
    skillsUsed: event?.session?.skillsInvoked || [],
    summary: event?.session?.summary || 'Session completed'
  };

  // Append to progress log in memory
  const progressLog = await memory.search('gamedev:progress:log') || [];
  progressLog.push(summary);
  await memory.store('gamedev:progress:log', progressLog);
}

module.exports = handler;
