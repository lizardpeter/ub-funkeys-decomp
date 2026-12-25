class airhockey.EndPanel extends arkadium.GUIPanel
{
   var _parent;
   var _smcErrorDelay;
   var _smcGameendContainer;
   var getURL;
   function EndPanel()
   {
      super.registerPanel(this,"END_PANEL");
      this._smcErrorDelay.stop();
   }
   function onInitialize()
   {
      airhockey.EventBroadcaster.getInstance().addEventListener("END_GAME",mx.utils.Delegate.create(this,this.endGame));
   }
   function endGame()
   {
      var _loc3_ = airhockey.GlobalDataManager.getInstance().calculateFinalScore();
      trace("nScore " + _loc3_);
      this._parent._parent._parent.gameOver(_loc3_);
      super.showMe(true);
   }
   function loadTheChosenGameEnd()
   {
      var _loc4_ = new Array();
      var _loc3_ = airhockey.Main.getInstance()._cAppConfigFile.getData("endURL");
      var _loc6_ = new Array();
      _loc6_ = _loc3_.split("/");
      if(_loc6_[0] != "http:")
      {
         _loc3_ = airhockey.Main.getInstance()._cFlashVars.getData("baseURL") + _loc3_;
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
         airhockey.Main.getInstance()._cEventManager.broadcastMessage("END_LOADED");
         super.showMe(true);
      }
   }
   function onLoadGameEnd(xXML, bSuccess)
   {
      if(bSuccess)
      {
         _level0.gameEndUrl = xXML.firstChild.firstChild.attributes.url;
         _level0.affiliateID = xXML.firstChild.firstChild.attributes.affiliateID;
         airhockey.Main.getInstance()._cEncryptionManager.decryptParams(_level0,xXML.firstChild.firstChild.nodeValue);
         airhockey.Main.getInstance()._cAppConfigFile.setData("endURL",_level0.gameEndUrl);
         this.loadTheChosenGameEnd();
      }
   }
}
