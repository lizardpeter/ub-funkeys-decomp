class controls.popup.fishing.CCreepyPopUp extends CPopup
{
   var close_btn;
   var container_mc;
   var message_cl;
   var owner;
   var root;
   function CCreepyPopUp()
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.close_btn._visible = false;
      this.loadGame();
   }
   function loadGame(Void)
   {
      CLogger.trace("CCreepyPopUp::loadGame: ");
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "night_creepy.swf");
   }
   function startFishing(Void)
   {
      CLogger.trace("CCreepyPopUp::startFishing: " + getTimer());
      this.close_btn._visible = true;
      this.container_mc.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
   }
   function stopFishing(Void)
   {
      _global.setTimeout(this.owner,"closePopup",1000,this);
   }
}
