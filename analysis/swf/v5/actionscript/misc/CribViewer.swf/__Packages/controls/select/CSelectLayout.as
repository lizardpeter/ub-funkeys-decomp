class controls.select.CSelectLayout extends CPopup
{
   var _visible;
   var container_mc;
   var lay_id;
   var okObj;
   var onEnterFrame;
   var popupMng_mc;
   var root;
   function CSelectLayout()
   {
      super();
      this.popupMng_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).popupMng_mc;
      this._visible = false;
      this.loadContent();
   }
   function loadContent(Void)
   {
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "layouts.swf");
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            if(Boolean(utils.storages.CStaticStorage.getData("isGarage")))
            {
               this.container_mc.gotoAndStop("garage");
            }
            _global.setTimeout(this,"initCtrls",100);
            this.onEnterFrame = null;
         }
      };
   }
   function initCtrls(Void)
   {
      CLogger.trace("CSelectLayout::initCtrls: ");
      this.container_mc.label_txt.setStyle("color",16777215);
      this.container_mc.label_txt.setStyle("fontSize",20);
      this.container_mc.label_txt.text = " " + this.getMsgMng().getMsgById("label_select_lay");
      var _loc2_;
      if(this.root.User.hasCar())
      {
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            this.container_mc["icon_" + _loc2_.toString() + "_mc"].gotoAndStop(2);
            _loc2_ = _loc2_ + 1;
         }
      }
      this._visible = true;
   }
   function laodLayout(__num)
   {
      this.popupMng_mc.playClickSFX();
      this.okObj.setLayout(__num);
      this.lay_id = __num;
   }
   function laodLayoutGarage(__num)
   {
      this.laodLayout(__num);
   }
   function clickOnOK(Void)
   {
      if(this.lay_id != null)
      {
         super.clickOnOK();
      }
   }
}
