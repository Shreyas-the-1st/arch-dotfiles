user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("browser.tabs.allow_transparent_browser", true);
user_pref("zen.view.use-single-toolbar", true);
user_pref("layout.css.prefers-color-scheme.content-override", 0);

// Cap Fission worker process sprawl and unload idle tabs under memory pressure
user_pref("dom.ipc.processCount", 4);
user_pref("dom.ipc.processCount.webIsolated", 2);
user_pref("browser.tabs.unloadOnLowMemory", true);
user_pref("browser.low_commit_space_threshold_mb", 3072);
