class controls.popup.chat.CChatHelpPopUp extends CPopup
{
   var _parent;
   var container_mc;
   var message_cl;
   var onEnterFrame;
   var root;
   var startT;
   function CChatHelpPopUp()
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.loadContent();
      this.startT = getTimer();
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            this.onEnterFrame = null;
         }
         else if(getTimer() - this._parent.startT > 10000)
         {
            this._parent.clickOnClose();
         }
      };
   }
   function loadContent(Void)
   {
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "chat_help.swf");
      _global.setTimeout;
   }
}
