class mummy_3d_match.game.IntroPanel extends mummy_3d_match.common.GUIPanel
{
   var gotoAndPlay;
   var stopAnimation;
   function IntroPanel()
   {
      super.registerPanel(this,"INTRO_PANEL");
   }
   function onInitialize()
   {
      this.gotoAndPlay(2);
      super.showMe(true);
   }
   function startGame()
   {
      this.stopAnimation();
      if(mummy_3d_match.game.DataManager.getInstance()._bXmlLoaded)
      {
         mummy_3d_match.game.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
         super.showMe(false);
      }
      else
      {
         this.gotoAndPlay("WaitingFrame");
      }
   }
}
