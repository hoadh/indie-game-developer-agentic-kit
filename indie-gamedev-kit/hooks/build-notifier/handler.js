/**
 * Build Notifier Hook
 * Event: agent:bootstrap
 * Checks for new game builds and notifies configured channels.
 *
 * @param {object} params
 * @param {object} params.event - The agent:bootstrap event data
 * @param {object} params.memory - Memory access interface
 * @param {object} params.config - Plugin configuration
 * @param {object} params.message - Messaging interface for channel delivery
 */
async function handler({ event, memory, config, message }) {
  const buildPath = config?.gamedev?.buildPath;
  if (!buildPath) return; // No build path configured, skip

  const alertChannel = config?.gamedev?.alertChannel;
  if (!alertChannel) return; // No alert channel configured, skip

  // Get last known build timestamp from memory
  const lastBuild = await memory.search('gamedev:build:lastTimestamp');

  // Check current build directory for latest file
  const currentBuild = await memory.search('gamedev:build:current');
  if (!currentBuild || !currentBuild.timestamp) return;

  // Compare timestamps
  if (lastBuild && currentBuild.timestamp <= lastBuild.timestamp) return;

  // New build detected — notify channel
  await message.send(alertChannel, {
    text: `🔨 New build detected!\nVersion: ${currentBuild.version || 'unknown'}\nPlatform: ${currentBuild.platform || 'unknown'}\nTime: ${new Date(currentBuild.timestamp).toISOString()}`
  });

  // Update last known build timestamp
  await memory.store('gamedev:build:lastTimestamp', {
    timestamp: currentBuild.timestamp
  });
}

module.exports = handler;
