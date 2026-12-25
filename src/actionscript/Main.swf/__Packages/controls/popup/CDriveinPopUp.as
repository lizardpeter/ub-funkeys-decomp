class controls.popup.CDriveinPopUp extends CPopup
{
   function CDriveinPopUp(Void)
   {
      super();
      this.loadContent();
   }
   function loadContent(Void)
   {
      CLogger.trace("CDriveinPopUp::loadContent: ");
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC", "")) + "drivein_popup.swf");
   }
}
