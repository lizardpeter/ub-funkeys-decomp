class controls.popup.menu.CMainMenuPopUp extends CPopup
{
   var owner;
   var root;
   var st_mc;
   function CMainMenuPopUp(Void)
   {
      super();
   }
   function init(Void)
   {
      var _loc3_ = Number(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN"));
      if(_loc3_)
      {
         this.st_mc.gotoAndStop("wv");
      }
      else
      {
         this.st_mc.gotoAndStop("fs");
      }
      super.init();
   }
   function onScreenTypeClick(__type)
   {
      utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",__type);
      this.root.popupMng_mc.playClickSFX();
      this.root.Comm.sendFullScreen(__type);
      fscommand("fullscreen",__type);
      if(__type)
      {
         this.st_mc.gotoAndStop("wv");
      }
      else
      {
         this.st_mc.gotoAndStop("fs");
      }
      this.saveOptions(__type);
   }
   function onMainMenuClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.root.openMainMenu();
      super.clickOnClose();
   }
   function onCreditsClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.owner.openPopup("credits","");
      this.clickOnClose();
   }
   function onQuitGameClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.root.onQuitGameClick();
   }
   function saveOptions(__type)
   {
      var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"fullscreen",true);
      if(_loc3_ == null)
      {
         _loc3_ = this.root.User.addNewNode(_loc2_,"fullscreen");
      }
      _loc3_.attributes.value = __type;
      this.root.Comm.saveData("system","options",_loc2_);
   }
}
