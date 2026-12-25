class controls.popup.postcard.CPostcardPopUp extends CPopup
{
   var container_mc;
   var message_cl;
   var root;
   var zone_str;
   function CPostcardPopUp()
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.loadContent();
   }
   function loadContent(Void)
   {
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + this.zone_str + "_postcard.swf");
   }
   function clickOnClose(Void)
   {
      this.container_mc.post_mc.clickOnClose();
      super.clickOnClose();
   }
}
