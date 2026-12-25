class controls.popup.crib.CSelectCribLayoutPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var layoutId_str;
   var preview_mc;
   function CSelectCribLayoutPopUp()
   {
      super();
      this._mcPopup.type = "crib_select";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.preview_mc = this._mcSmartPopup.preview_mc;
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("label_select_lay");
      var _loc3_ = this._mcSmartPopup.msg_txt._y;
      var _loc4_ = this._mcSmartPopup.msg_txt._height;
      var _loc2_ = this._mcSmartPopup.msg_txt.textHeight;
      this._mcSmartPopup.msg_txt._y = _loc3_ + (_loc4_ - _loc2_) / 2;
      this.createPreview();
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcPopup._visible = true;
   }
   function createPreview(Void)
   {
      var _loc13_ = this._User.hasCar();
      var _loc9_ = this._oParams.preview_arr;
      var _loc10_ = _loc9_.length;
      var _loc12_ = _loc10_ < 3 ? Math.round(460 / (_loc10_ + 1)) - 60 : 0;
      var _loc11_ = _loc10_ <= 3 ? 75 : 0;
      var _loc4_ = 0;
      var _loc2_ = 0;
      var _loc5_;
      var _loc6_;
      var _loc8_;
      var _loc7_;
      var _loc3_;
      while(_loc2_ < _loc10_)
      {
         _loc4_ = _loc2_ % 3 != 0 ? _loc4_ : _loc2_ / 3;
         _loc5_ = _loc12_ + 170 * (_loc2_ - _loc4_ * 3);
         _loc6_ = _loc11_ + 140 * _loc4_;
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc9_[_loc2_],"id","0");
         _loc7_ = (!(_loc13_ && this._oParams.rid == "l") ? "" : "g") + _loc9_[_loc2_].attributes.iconurl;
         _loc3_ = this.preview_mc.attachMovie("icon_mc","icon_" + _loc2_.toString() + "_mc",_loc2_);
         _loc3_._x = _loc5_;
         _loc3_._y = _loc6_;
         _loc3_.createEmptyMovieClip("prew_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_CRIB_LAYOUT")) + _loc7_);
         _loc3_._btn.onRelease = utils.delegate.DelegateX.create(this,this.onSelectLayout,_loc8_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function onSelectLayout(__id)
   {
      if(__id == this.layoutId_str)
      {
         return undefined;
      }
      this.layoutId_str = __id;
      this._oParams.setFun.apply(this._oParams.mc,[__id]);
   }
   function clickOnOk(Void)
   {
      if(this.layoutId_str == null)
      {
         return undefined;
      }
      this._oParams.okFun.apply(this._oParams.mc);
      this.closePopup();
   }
}
