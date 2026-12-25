class controls.popup.menu.CCreditsPopUp extends CPopup
{
   var _parent;
   var container_mc;
   var content_mc;
   var label_txt;
   var nContentHeight;
   var nContentStartY;
   var onEnterFrame;
   var onMouseMove;
   var root;
   var slider_max_y;
   var slider_mc;
   var slider_min_y;
   var step;
   var stopDrag;
   function CCreditsPopUp(Void)
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.loadContent();
   }
   function loadContent(Void)
   {
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "credits.swf");
      this.onEnterFrame = function()
      {
         if(this.content_mc.getBytesTotal() == this.content_mc.getBytesLoaded() && this.content_mc._width > 0)
         {
            this.initCredits();
            this.onEnterFrame = null;
         }
      };
   }
   function initCredits(Void)
   {
      this.slider_mc = this.content_mc.slider_mc;
      this.label_txt = this.content_mc.label_txt;
      this.container_mc = this.content_mc.container_mc;
      this.slider_min_y = this.slider_mc._y;
      this.slider_max_y = 474;
      this.nContentHeight = 0;
      this.nContentStartY = this.container_mc._y;
      this.label_txt.setStyle("color",16777215);
      this.label_txt.setStyle("fontSize",17);
      this.label_txt.text = " " + this.root.DataMng.getMessageData("label_credits").message;
      this.slider_mc._btn.onPress = mx.utils.Delegate.create(this,this.onSliderPress);
      this.slider_mc._btn.onRelease = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.slider_mc._btn.onReleaseOutside = mx.utils.Delegate.create(this,this.onSliderRelease);
      this.content_mc.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "credits.png");
      this.content_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._height > 0)
         {
            this._parent.container_mc = this.container_mc;
            this.container_mc._visible = true;
            this._parent.nContentHeight = this.container_mc._height;
            this._parent.step = (this._parent.nContentHeight - (this._parent.slider_max_y - this._parent.slider_min_y) + 2) / (this._parent.slider_max_y - this._parent.slider_min_y);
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
      this.slider_mc.startDrag(false,_loc2_,this.slider_min_y,_loc2_,this.slider_max_y);
      this.onMouseMove = mx.utils.Delegate.create(this,this.onSliderMove);
   }
   function onSliderRelease(Void)
   {
      this.stopDrag();
      delete this.onMouseMove;
   }
   function onSliderMove(Void)
   {
      var _loc2_ = (this.slider_mc._y - this.slider_min_y) * this.step;
      CLogger.trace("this.container_mc=" + this.container_mc);
      CLogger.trace("this.nContentHeight=" + this.nContentHeight);
      CLogger.trace("this.step=" + this.step);
      this.container_mc._y = this.nContentStartY - _loc2_;
   }
}
