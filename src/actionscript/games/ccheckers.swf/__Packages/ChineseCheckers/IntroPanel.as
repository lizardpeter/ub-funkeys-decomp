class ChineseCheckers.IntroPanel extends arkadium.GUIPanel
{
   function IntroPanel()
   {
      super.registerPanel(this, "INTRO_PANEL");
   }
   function onInitialize()
   {
      super.showMe(true);
   }
   function startGame()
   {
      ChineseCheckers.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
}
