class grid.EndPanel extends arkadium.GUIPanel
{
   var _sbtRestart;
   var _smcErrorDelay;
   var _smcGameendContainer;
   var gameOver_mc;
   var getURL;
   function EndPanel()
   {
      if(!grid.Main.getInstance().toD)
      {
         this.gameOver_mc._x = -108;
         this.gameOver_mc._y = 32;
         this.gameOver_mc._btnOk.onRelease = mx.utils.Delegate.create(this,this.restartGame);
      }
      super.registerPanel(this,"END_PANEL");
      this._sbtRestart.onRelease = mx.utils.Delegate.create(this,this.restartGame);
      this._smcErrorDelay.stop();
   }
   function onInitialize()
   {
      grid.Main.getInstance()._cEventManager.addEventListener("END_GAME",mx.utils.Delegate.create(this,this.endGame));
   }
   function restartGame()
   {
      this._smcGameendContainer.endContainer.removeMovieClip();
      grid.Main.getInstance()._cEventManager.broadcastMessage("RESTART_GAME");
      super.showMe(false);
   }
   function endGame()
   {
      var _loc3_ = grid.DataManager.getInstance().getScore();
      if(!grid.Main.getInstance().toD)
      {
         this.gameOver_mc.mcOver.gameOverText_mc.ScoreTxt.text = _loc3_;
      }
      this._smcGameendContainer._sdtScore.text = _loc3_;
      this._smcGameendContainer.g_numScore = _loc3_;
      _level0.g_numScore = _loc3_;
      super.showMe(true);
   }
   function loadTheChosenGameEnd()
   {
      var _loc4_ = new Array();
      var _loc3_ = grid.Main.getInstance()._cAppConfigFile.getData("endURL");
      var _loc6_ = new Array();
      _loc6_ = _loc3_.split("/");
      if(_loc6_[0] != "http:")
      {
         _loc3_ = grid.Main.getInstance()._cFlashVars.getData("baseURL") + _loc3_;
      }
      _loc4_ = _loc3_.split(".");
      var _loc5_ = _loc4_[_loc4_.length - 1];
      var _loc7_;
      if(_loc5_ == "aspx" || _loc5_ == "html")
      {
         this.getURL(_loc3_,"_self");
      }
      else
      {
         _loc7_ = this._smcGameendContainer.createEmptyMovieClip("endContainer",100);
         this._smcGameendContainer.endContainer.loadMovie(_loc3_,_loc7_);
         _level0.playAgain = this._smcGameendContainer.playAgain = this.restartGame;
         grid.Main.getInstance()._cEventManager.broadcastMessage("END_LOADED");
         super.showMe(true);
      }
   }
   function onLoadGameEnd(xXML, bSuccess)
   {
      if(bSuccess)
      {
         _level0.gameEndUrl = xXML.firstChild.firstChild.attributes.url;
         _level0.affiliateID = xXML.firstChild.firstChild.attributes.affiliateID;
         grid.Main.getInstance()._cEncryptionManager.decryptParams(_level0,xXML.firstChild.firstChild.nodeValue);
         grid.Main.getInstance()._cAppConfigFile.setData("endURL",_level0.gameEndUrl);
         this.loadTheChosenGameEnd();
      }
   }
}
