class controls.popup.menu.CCreditsPopUp extends CPopup
{
   var container_mc;
   var nContentHeight;
   var nContentStartY;
   var objDataSet;
   var onEnterFrame;
   var onMouseMove;
   var slider_max_y;
   var slider_mc;
   var slider_min_y;
   var stopDrag;
   function CCreditsPopUp(Void)
   {
      super();
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      _global.setTimeout(this,"initCredits",100);
   }
   function initCredits(Void)
   {
      this.slider_min_y = this.slider_mc._y;
      this.slider_max_y = 474;
      this.nContentHeight = 0;
      this.nContentStartY = this.container_mc._y;
      this.slider_mc._btn.onPress = mx.utils.Delegate.create(this,this.onSliderPress);
      this.slider_mc._btn.onRelease = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.slider_mc._btn.onReleaseOutside = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "credits.png");
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._height > 0)
         {
            this.container_mc._visible = true;
            this.nContentHeight = this.container_mc._height;
            this.onEnterFrame = null;
         }
         else
         {
            this.container_mc._visible = false;
         }
      };
   }
   function onSliderPress(Void)
   {
      var _loc2_ = this.slider_mc._x;
      var _loc3_ = this.slider_max_y;
      this.slider_mc.startDrag(false,_loc2_,this.slider_min_y,_loc2_,_loc3_);
      this.onMouseMove = mx.utils.Delegate.create(this,this.onSliderMove);
   }
   function onSliderRelease(Void)
   {
      this.stopDrag();
      delete this.onMouseMove;
   }
   function onSliderMove(Void)
   {
      var _loc3_ = (this.nContentHeight - (this.slider_max_y - this.slider_min_y) + 2) / (this.slider_max_y - this.slider_min_y);
      var _loc2_ = (this.slider_mc._y - this.slider_min_y) * _loc3_;
      this.container_mc._y = this.nContentStartY - _loc2_;
   }
}
