class controls.popup.artifakts.CArtifaktsPopUp extends CPopup
{
   var bg_mc;
   var load_mc;
   var onEnterFrame;
   function CArtifaktsPopUp()
   {
      super();
   }
   function init(Void)
   {
      super.init();
   }
   function setImage(__type)
   {
      var _loc2_ = String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + __type + ".png";
      this.load_mc.loadMovie(_loc2_);
      this.onEnterFrame = function()
      {
         if(this.load_mc.getBytesLoaded() >= this.load_mc.getBytesTotal() && this.load_mc._width > 0)
         {
            this.load_mc._x = this.bg_mc._x + this.bg_mc._width / 2 - this.load_mc._width / 2;
            delete this.onEnterFrame;
         }
      };
   }
}
