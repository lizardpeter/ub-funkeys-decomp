class controls.popup.fishing.CFishingPopUp extends CPopup
{
   var close_btn;
   var container_mc;
   var message_cl;
   var onEnterFrame;
   var owner;
   var root;
   function CFishingPopUp()
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.close_btn._visible = false;
      this.loadGame();
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            _global.setTimeout(this,"fishingStart",500);
            this.onEnterFrame = null;
         }
      };
   }
   function loadGame(Void)
   {
      CLogger.trace("CFishingPopUp::loadGame: ");
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "island_fishing.swf");
   }
   function startFishing(Void)
   {
      CLogger.trace("CFishingPopUp::startFishing: " + getTimer());
      this.close_btn._visible = true;
      this.container_mc.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
   }
   function stopFishing(Void)
   {
      _global.setTimeout(this.owner,"closePopup",1000,this);
   }
}
