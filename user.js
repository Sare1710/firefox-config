// Permite încărcarea fișierelor userChrome.css din directorul chrome.
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Fundal transparent pentru câmpurile completate din managerul de parole.
// Sunt definite ambele variante pentru pagini în mod luminos și întunecat.
user_pref("ui.-moz-autofill-background", "transparent");
user_pref("ui.-moz-autofill-background.dark", "transparent");

// Păstrează imaginea paginii Firefox, dar ascunde conținutul de peste ea.
user_pref("browser.startup.homepage", "about:newtab");
user_pref("browser.newtabpage.enabled", true);
user_pref("browser.newtabpage.activity-stream.showSearch", false);
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
user_pref("browser.newtabpage.activity-stream.widgets.enabled", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
