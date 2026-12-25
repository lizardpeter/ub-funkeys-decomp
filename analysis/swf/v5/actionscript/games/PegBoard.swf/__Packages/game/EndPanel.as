class game.EndPanel extends arkadium.GUIPanelPegBoard
{
   var _sbtRestart;
   var _smcErrorDelay;
   var _smcGameendContainer;
   var getURL;
   function EndPanel()
   {
      super.registerPanel(this,"END_PANEL");
      this._sbtRestart.onRelease = mx.utils.Delegate.create(this,this.restartGame);
      this._smcErrorDelay.stop();
   }
   function onInitialize()
   {
      game.MainRadica.getInstance()._cEventManager.addEventListener("END_GAME",mx.utils.Delegate.create(this,this.endGame));
   }
   function restartGame()
   {
      this._smcGameendContainer.endContainer.removeMovieClip();
      game.MainRadica.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
   function endGame()
   {
      var _loc7_ = game.DataManager.getInstance().getScore();
      this._smcGameendContainer._sdtScore.text = _loc7_;
      this._smcGameendContainer.g_numScore = _loc7_;
      _level0.g_numScore = _loc7_;
      var _loc8_ = game.MainRadica.getInstance()._sFrameworkSetting;
      var _loc9_;
      var _loc6_;
      var _loc10_;
      var _loc5_;
      var _loc4_;
      var _loc11_;
      if(_loc8_ == "stolen" || _loc8_ == "gamecenter")
      {
         _loc9_ = game.MainRadica.getInstance()._cAppConfigFile.getData("gameEndSubmitUrl");
         if(_loc9_ == undefined)
         {
            _loc9_ = "http://freeplay.gamedek.com/gameend.aspx";
         }
         _loc6_ = "?";
         _loc10_ = _root.leaderBoardURL;
         _loc5_ = new Array();
         _loc5_ = _loc10_.split("");
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if("?" == _loc5_[_loc4_])
            {
               _loc6_ = "&";
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc11_ = new arkadium.XMLFiles();
         _loc11_.loadFile(this,this.onLoadGameEnd,_loc9_ + "" + _loc6_ + "params=" + game.MainRadica.getInstance()._cEncryptionManager.encryptParams("freePlayID=" + game.MainRadica.getInstance()._cAppConfigFile.getData("freeplayid") + "&score=" + _loc7_ + "&timeStamp=" + game.MainRadica.getInstance()._cAppConfigFile.getData("timeStamp")));
      }
      else if(_loc8_ == "config")
      {
         this.loadTheChosenGameEnd();
      }
      this._smcErrorDelay.gotoAndPlay(1);
      this._smcGameendContainer.stop();
      super.showMe(true);
   }
   function loadTheChosenGameEnd()
   {
      var _loc4_ = new Array();
      var _loc3_ = game.MainRadica.getInstance()._cAppConfigFile.getData("endURL");
      _loc4_ = _loc3_.split(".");
      var _loc5_ = _loc4_[_loc4_.length - 1];
      var _loc6_;
      if(_loc5_ == "aspx" || _loc5_ == "html")
      {
         this.getURL(_loc3_,"_self");
      }
      else
      {
         _loc6_ = this._smcGameendContainer.createEmptyMovieClip("endContainer",100);
         this._smcGameendContainer.endContainer.loadMovie(_loc3_,_loc6_);
         this._smcGameendContainer.playAgain = mx.utils.Delegate.create(this,this.restartGame);
         _level0.playAgain = mx.utils.Delegate.create(this,this.restartGame);
         game.MainRadica.getInstance()._cEventManager.broadcastMessage("END_LOADED");
         super.showMe(true);
      }
   }
   function onLoadGameEnd(xXML, bSuccess)
   {
      if(bSuccess)
      {
         _level0.gameEndUrl = xXML.firstChild.firstChild.attributes.url;
         _level0.affiliateID = xXML.firstChild.firstChild.attributes.affiliateID;
         game.MainRadica.getInstance()._cEncryptionManager.decryptParams(_level0,xXML.firstChild.firstChild.nodeValue);
         game.MainRadica.getInstance()._cAppConfigFile.setData("endURL",_level0.gameEndUrl);
         this.loadTheChosenGameEnd();
      }
   }
}
