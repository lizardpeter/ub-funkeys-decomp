class mummy_3d_match.game.EndPanel extends mummy_3d_match.common.GUIPanel
{
   var _sbtRestart;
   var _smcErrorDelay;
   var _smcGameendContainer;
   var getURL;
   function EndPanel()
   {
      super.registerPanel(this,"END_PANEL");
      this._sbtRestart.onPress = mx.utils.Delegate.create(this,this.restartGame);
      this._smcErrorDelay.stop();
   }
   function onInitialize()
   {
      mummy_3d_match.game.Main.getInstance()._cEventManager.addEventListener("END_GAME",mx.utils.Delegate.create(this,this.endGame));
   }
   function restartGame()
   {
      this._smcGameendContainer.mcGameEnd.removeMovieClip();
      mummy_3d_match.game.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
   function endGame()
   {
      super.showMe(true);
      var _loc3_ = mummy_3d_match.game.DataManager.getInstance().getScore();
      this._smcGameendContainer.g_numScore = _loc3_;
      trace("tell " + mummy_3d_match.game.Main.getInstance()._smcMyStage + " that " + _loc3_);
      mummy_3d_match.game.Main.getInstance()._smcMyStage._parent.gameOver(_loc3_);
   }
   function loadTheChosenGameEnd()
   {
      var _loc4_ = new Array();
      var _loc3_ = mummy_3d_match.game.Main.getInstance()._cAppConfigFile.getData("endURL");
      _loc4_ = _loc3_.split(".");
      var _loc5_ = _loc4_[_loc4_.length - 1];
      var _loc6_;
      if(_loc5_ == "aspx" || _loc5_ == "html")
      {
         this.getURL(_loc3_,"_self");
      }
      else
      {
         _loc6_ = this._smcGameendContainer.createEmptyMovieClip("mcGameEnd",100);
         this._smcGameendContainer.mcGameEnd.loadMovie(_loc3_,_loc6_);
         _level0.playAgain = this._smcGameendContainer.playAgain = this.restartGame;
         mummy_3d_match.game.Main.getInstance()._cEventManager.broadcastMessage("END_LOADED");
         super.showMe(true);
      }
   }
   function onLoadGameEnd(xXML, bSuccess)
   {
      if(bSuccess)
      {
         _level0.gameEndUrl = xXML.firstChild.firstChild.attributes.url;
         _level0.affiliateID = xXML.firstChild.firstChild.attributes.affiliateID;
         mummy_3d_match.game.Main.getInstance()._cEncryptionManager.decryptParams(_level0,xXML.firstChild.firstChild.nodeValue);
         mummy_3d_match.game.Main.getInstance()._cAppConfigFile.setData("endURL",_level0.gameEndUrl);
         this.loadTheChosenGameEnd();
      }
   }
}
