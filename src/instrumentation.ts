export async function register() {
  if (process.env.NEXT_RUNTIME === 'nodejs') {
    console.log('[Init] Loading cache...');
    try {
      const { getMedicationsCache } = await import('@/lib/cache/medications');
      await getMedicationsCache();
      console.log('[Init] Cache ready');
    } catch (error) {
      console.error('[Init] Cache failed:', error);
    }
  }
}
