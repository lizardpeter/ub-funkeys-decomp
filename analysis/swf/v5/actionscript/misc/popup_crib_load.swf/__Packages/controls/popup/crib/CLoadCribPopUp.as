class controls.popup.crib.CLoadCribPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   var crib_arr;
   var crib_cnt;
   var crib_cur;
   var empty_str;
   var names_arr;
   function CLoadCribPopUp()
   {
      super();
      this._mcPopup.type = "crib_load";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.crib_arr = this._User.getSaveCribs();
      this.crib_cur = null;
      this.crib_cnt = this.crib_arr.length;
      this.names_arr = new Array();
      var _loc7_ = this._User.getCribName();
      this.empty_str = this._MsgMng.getMsgById("crib_empty").toUpperCase();
      var _loc3_ = 0;
      var _loc2_;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      while(_loc3_ < 3)
      {
         _loc2_ = unescape(utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[_loc3_],"name",this.empty_str).toUpperCase());
         if(_loc2_ == "")
         {
            _loc2_ = this.empty_str;
         }
         _loc6_ = this._MsgMng.getMsgById("crib_living_name") + " ";
         var empty_str = this._MsgMng.getMsgById("crib_empty");
         _loc5_ = this._mcSmartPopup["crib_" + _loc3_.toString() + "_txt"];
         this.setDefaultFont(_loc5_);
         _loc5_.text = _loc6_ + _loc2_;
         this.names_arr[_loc3_] = _loc2_;
         _loc4_ = this._mcSmartPopup["sel_" + _loc3_.toString() + "_mc"];
         _loc4_._btn.onRelease = utils.delegate.DelegateX.create(this,this.selectedCrib,_loc4_);
         if(_loc2_ != this.empty_str && _loc2_ == _loc7_)
         {
            this.selectedCrib(_loc4_);
         }
         _loc3_ = _loc3_ + 1;
      }
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("crib_living_load");
      var _loc9_ = this._mcSmartPopup.msg_txt._y;
      var _loc10_ = this._mcSmartPopup.msg_txt._height;
      var _loc8_ = this._mcSmartPopup.msg_txt.textHeight;
      this._mcSmartPopup.msg_txt._y = _loc9_ + (_loc10_ - _loc8_) / 2;
      this._mcPopup._visible = true;
   }
   function selectedCrib(__mc)
   {
      this.crib_cur = Number(__mc._name.split("_")[1]);
      var _loc2_ = 0;
      while(_loc2_ < this.crib_cnt)
      {
         this._mcSmartPopup["sel_" + _loc2_.toString() + "_mc"].gotoAndStop(1);
         this._mcSmartPopup["crib_" + _loc2_.toString() + "_txt"].selectable = false;
         _loc2_ = _loc2_ + 1;
      }
      __mc.gotoAndStop("sel");
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_ = this.names_arr[this.crib_cur];
      var _loc3_;
      if(_loc2_ == "" || _loc2_ == this.empty_str || this.crib_cur == null)
      {
         _loc3_ = this._MsgMng.getMsgById("crib_living_load_an");
         this._mcPopupMng.openPopup("small",_loc3_,5);
         return undefined;
      }
      this._mcRoot.Comm.sendLoadCrib(_loc2_);
      this._oParams.obj[this._oParams.fun]();
      this.closePopup();
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
}
