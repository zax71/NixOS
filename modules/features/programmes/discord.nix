{ inputs, ... }: {
  flake.modules.homeManager.discord =
    { ... }:
    {
      imports = [ inputs.nixcord.homeModules.nixcord ];

      programs.nixcord = {
        enable = true;

        discord.electron = {
          enable = true;
          commandLineArgs = [
            "--enable-wayland-ime"
          ];
          clientMod = "vencord";
          #openASAR.enable = false;
        };
        config = {
          themeLinks = [
            "https://raw.githubusercontent.com/zax71/discord-themes/refs/heads/main/theme.css"
          ];
          plugins = {
            blurNsfw.enable = true;
            clearUrls.enable = true;
            crashHandler.enable = true;
            dontRoundMyTimestamps.enable = true;
            #friendsSince.enable = true;
            fullSearchContext.enable = true;
            validReply.enable = true;
            validUser.enable = true;
            memberCount = {
              enable = true;
              memberList = false;
            };
            noOnboardingDelay.enable = true;
            noPendingCount.enable = true;
            noReplyMention.enable = true;
            typingIndicator.enable = true;
          };
        };
      };
    };
}
