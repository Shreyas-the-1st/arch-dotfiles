// Keep Fission site isolation active while capping isolated processes to 2
user_pref("fission.autostart", true);
user_pref("dom.ipc.processCount.webIsolated", 2);
user_pref("dom.ipc.processCount", 2);
user_pref("dom.ipc.keepProcessesAlive.webIsolated.perOrigin", 1);

// Trim bfcache (back/forward uncompressed page snapshots) and RAM caches
user_pref("browser.sessionhistory.max_total_viewers", 1);
user_pref("browser.cache.memory.enable", true);
user_pref("browser.cache.memory.capacity", 65536);
user_pref("media.memory_cache_max_size", 32768);

// Keep vertical tabs and Espresso userChrome.css active
user_pref("sidebar.revamp", true);
user_pref("sidebar.verticalTabs", true);
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
