class controls.popup.ugg.CUggQuestionPopUp extends controls.popup.CSmallYesNoPopUp
{
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var setDefaultFont;
   function CUggQuestionPopUp()
   {
      super();
      this._mcPopup.type = "ugg_question";
   }
   function init(Void)
   {
      super.init();
      var _loc3_ = new MovieClipLoader();
      _loc3_.addListener(this);
      _loc3_.loadClip(this._oParams.url_str,this._mcSmartPopup.prev_mc.createEmptyMovieClip("tmp_mc",1));
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this._mcSmartPopup.name_txt.text = this._oParams.name_str.toUpperCase();
   }
   function onLoadInit(__mc)
   {
      var _loc2_ = this._mcSmartPopup.prev_mc.createEmptyMovieClip("pic_mc",2);
      var _loc4_ = new flash.display.BitmapData(__mc._width,__mc._height,true,0);
      _loc4_.draw(__mc);
      _loc2_.attachBitmap(_loc4_,1,"auto",true);
      __mc.removeMovieClip();
      var _loc5_ = 8000 / _loc2_._width;
      _loc2_._xscale = _loc5_;
      _loc2_._yscale = _loc5_;
   }
}
