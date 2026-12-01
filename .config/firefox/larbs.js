// These are changes made on top of the Arkenfox/user.js defaults.
// Keep overrides aligned with strong privacy defaults; avoid weakening transport,
// cookie, or tracking protections here.

// Disable sponsored/remote suggestions in the URL bar:
user_pref("browser.urlbar.quicksuggest.enabled", false);
user_pref("browser.urlbar.suggest.topsites", false); // [FF78+]
user_pref("browser.urlbar.suggest.quicksuggest.nonsponsored", false);
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);

// Do not suggest web history in the URL bar:
user_pref("browser.urlbar.suggest.history", false);

// Do not prefill forms or passwords:
user_pref("signon.prefillForms", false);
user_pref("signon.autofillForms", false);

// Do not autocomplete in the URL bar:
user_pref("browser.urlbar.autoFill", false);

// Enable the addition of search keywords:
user_pref("keyword.enabled", true);

// Enforce HTTPS-only mode (do not allow plain HTTP by default):
user_pref("dom.security.https_only_mode", true);
user_pref("dom.security.https_only_mode_send_http_background_request", false);

// Cookie isolation and stricter retention:
// Prefer partitioning/strict handling over long-lived cross-site cookies.
user_pref("network.cookie.cookieBehavior", 5); // strict/block cross-site tracking behavior
user_pref("network.cookie.lifetimePolicy", 2); // session-limited where supported
user_pref("privacy.partition.network_state", true);

// Disable web notifications and push:
user_pref("dom.webnotifications.serviceworker.enabled", false);
user_pref("dom.push.enabled", false);

// Disable Pocket:
user_pref("extensions.pocket.enabled", false);

// Clear private state on shutdown (cookies/site data included):
user_pref("privacy.sanitize.sanitizeOnShutdown", true);
user_pref("privacy.clearOnShutdown.cookies", true);
user_pref("privacy.clearOnShutdown_v2.cookiesAndStorage", true);

// Enable custom userChrome.js:
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Disable Firefox Sync and its menu entries:
user_pref("identity.fxaccounts.enabled", false);

// Fix the issue where right mouse button instantly clicks:
user_pref("ui.context_menus.after_mouseup", true);
