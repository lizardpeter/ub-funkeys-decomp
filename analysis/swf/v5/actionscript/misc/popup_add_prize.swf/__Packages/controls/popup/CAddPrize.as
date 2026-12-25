class controls.popup.CAddPrize extends CSmartPopup
{
   var _mcPopup;
   var _oParams;
   var _parent;
   var _sfxClick;
   var _visible;
   var _y;
   var container_mc;
   var load_mc;
   var mes_txt;
   var onEnterFrame;
   function CAddPrize()
   {
      super();
      this._mcPopup.type = "add_prize";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this.mes_txt);
      this.mes_txt.text = this._oParams.mes_str.toUpperCase();
      this.load_mc._visible = false;
      this.load_mc.createEmptyMovieClip("container_mc",1).loadMovie(this._oParams.url_str);
      this.load_mc.onEnterFrame = function()
      {
         var _loc2_;
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this.container_mc.gotoAndStop(this._parent._oParams.frame);
            this.container_mc._x -= Math.round(this.container_mc._width / 2);
            this.container_mc._y -= Math.round(this.container_mc._height / 2);
            _loc2_ = this._parent.mes_txt._y + this._parent.mes_txt.textHeight;
            if(_loc2_ + this.container_mc._height < 145)
            {
               this._y = Math.round((145 + _loc2_) / 2);
            }
            else
            {
               this._y = Math.round(145 - this.container_mc._height / 2);
            }
            this._visible = true;
            delete this.onEnterFrame;
         }
      };
      this._mcPopup._visible = true;
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      this._oParams.funYes.apply(this._oParams.obj,this._oParams.argYes);
      this.closePopup();
   }
}
