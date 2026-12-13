_: {
  # `policies` is baked into the package's distribution/policies.json, the
  # macOS-trusted location, and `profiles.<name>.settings` becomes the profile's
  # user.js. https://wiki.nixos.org/wiki/Firefox
  programs.firefox = {
    enable = true;

    policies = {
      # macOS-only: Firefox does not enable the enterprise-policies engine just
      # because policies exist, so without this about:policies reads "inactive"
      # and ExtensionSettings never applies.
      EnterprisePoliciesEnabled = true;

      # The self-updater rewrites the app bundle in place, and the next deploy
      # reverts it to the nixpkgs version, leaving the profile one version ahead.
      DisableAppUpdate = true;

      ExtensionSettings = let
        # `updates_disabled` pins whichever version first launch resolves from
        # the AMO slug.
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
        forced = short: {
          install_url = moz short;
          installation_mode = "force_installed";
          updates_disabled = true;
        };
      in {
        "*".installation_mode = "allowed";

        "ATBC@EasonWong" = forced "adaptive-tab-bar-colour";
        # Biometric unlock talks to the auto-updating desktop app over native
        # messaging, so a pinned extension drifts out of protocol with it.
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = moz "bitwarden-password-manager";
          installation_mode = "force_installed";
          default_area = "navbar";
        };
        "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = forced "vimium-ff";
        "sponsorBlocker@ajay.app" = forced "sponsorblock";
        "@react-devtools" = forced "react-devtools";
        "gdpr@cavi.au.dk" = forced "consent-o-matic";
      };
    };

    profiles.default = {
      id = 0;
      isDefault = true;

      settings = {
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "browser.toolbars.bookmarks.visibility" = "always";

        "privacy.userContext.enabled" = true;
        "privacy.userContext.ui.enabled" = true;

        # Passwords live in Bitwarden.
        "signon.rememberSignons" = false;
        "signon.management.page.breach-alerts.enabled" = false;

        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;

        "browser.search.region" = "GB";
        "browser.urlbar.placeholderName" = "Google";
        "browser.urlbar.suggest.trending" = false;
        "intl.regional_prefs.use_os_locales" = true;

        "browser.contentblocking.category" = "standard";
        "privacy.clearOnShutdown_v2.formdata" = true;

        # Captured verbatim from a customised profile; not hand-editable.
        "browser.uiCustomization.state" = ''{"placements":{"widget-overflow-fixed-list":[],"unified-extensions-area":["sponsorblocker_ajay_app-browser-action","_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action","jid1-mnnxcxisbpnsxq_jetpack-browser-action","atbc_easonwong-browser-action","_react-devtools-browser-action","gdpr_cavi_au_dk-browser-action"],"nav-bar":["sidebar-button","back-button","forward-button","stop-reload-button","customizableui-special-spring1","vertical-spacer","urlbar-container","customizableui-special-spring2","downloads-button","fxa-toolbar-menu-button","reset-pbm-toolbar-button","_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action","unified-extensions-button","firefox-view-button","alltabs-button"],"TabsToolbar":[],"vertical-tabs":["tabbrowser-tabs"],"PersonalToolbar":["personal-bookmarks"]},"seen":["reset-pbm-toolbar-button","developer-button","screenshot-button","atbc_easonwong-browser-action","jid1-mnnxcxisbpnsxq_jetpack-browser-action","_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action","_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action","sponsorblocker_ajay_app-browser-action","_react-devtools-browser-action","gdpr_cavi_au_dk-browser-action"],"dirtyAreaCache":["nav-bar","vertical-tabs","PersonalToolbar","TabsToolbar","unified-extensions-area"],"currentVersion":24,"newElementCount":2}'';
      };
    };
  };
}
