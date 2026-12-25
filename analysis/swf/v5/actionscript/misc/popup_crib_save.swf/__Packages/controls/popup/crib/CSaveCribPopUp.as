class controls.popup.crib.CSaveCribPopUp extends CSmartPopup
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
   function CSaveCribPopUp()
   {
      super();
      this._mcPopup.type = "crib_save";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.crib_arr = this._User.getSaveCribs();
      this.crib_cnt = this.crib_arr.length;
      this.crib_cur = null;
      var _loc7_ = this._User.getCribName();
      this.empty_str = this._MsgMng.getMsgById("crib_empty").toUpperCase();
      var _loc2_ = 0;
      var _loc4_;
      var _loc6_;
      var _loc3_;
      var _loc5_;
      while(_loc2_ < 3)
      {
         _loc4_ = this._mcSmartPopup["crib_" + _loc2_.toString() + "_txt"];
         _loc6_ = this._mcSmartPopup["label_" + _loc2_.toString() + "_txt"];
         this.setDefaultFont(_loc4_);
         this.setDefaultFont(_loc6_);
         _loc3_ = unescape(utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[_loc2_],"name",this.empty_str)).toUpperCase();
         if(_loc3_ == "")
         {
            _loc3_ = this.empty_str;
         }
         _loc4_.text = _loc3_;
         _loc4_.selectable = false;
         _loc4_.restrict = "A-Za-z0-9Г‡ГјГ©ГўГ¤Г ГҐГ§ГЄГ«ГЁГЇГ®Г¬Г„Г…Г‰Г¦Г†ГґГ¶ГІГ»Г№ГїГ–ГњГёГГЎГ­ГіГєГ±Г‘ГЃГ‚ГЂГЈГѓГ°ГђГЉГ‹Г€Д±ГЌГЋГЏГЊГ“ГџГ”Г’ГµГ•ГѕГћГљГ›Г™ГЅГќ";
         _loc4_.maxChars = 30;
         _loc6_.text = this._MsgMng.getMsgById("crib_living_name");
         _loc5_ = this._mcSmartPopup["sel_" + _loc2_.toString() + "_mc"];
         _loc5_._btn.onRelease = utils.delegate.DelegateX.create(this,this.selectedCrib,_loc5_);
         if(_loc3_ != this.empty_str && _loc3_ == _loc7_)
         {
            this.selectedCrib(_loc5_);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("crib_living_save");
      var _loc9_ = this._mcSmartPopup.msg_txt._y;
      var _loc10_ = this._mcSmartPopup.msg_txt._height;
      var _loc8_ = this._mcSmartPopup.msg_txt.textHeight;
      this._mcSmartPopup.msg_txt._y = _loc9_ + (_loc10_ - _loc8_) / 2;
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      if(this.crib_cnt == 0)
      {
         this.selectedCrib(this._mcSmartPopup.sel_0_mc);
      }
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
      var _loc4_ = this._mcSmartPopup["crib_" + this.crib_cur.toString() + "_txt"];
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[this.crib_cur],"name",this.empty_str).toUpperCase();
      if(_loc3_ == "")
      {
         _loc3_ = this.empty_str;
      }
      if(_loc3_ == this.empty_str)
      {
         _loc4_.selectable = true;
         Selection.setFocus(_loc4_);
      }
      else
      {
         this._mcRoot.cteateTempFocus();
      }
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      var _loc4_ = this._mcSmartPopup["crib_" + this.crib_cur.toString() + "_txt"];
      if(!this._mcRoot.Format.checkNaughty(_loc4_))
      {
         return undefined;
      }
      var _loc3_ = _loc4_.text;
      var _loc5_;
      if(_loc3_ == "" || _loc3_ == this.empty_str || this.nameDuplicate(_loc3_) == true)
      {
         _loc5_ = this._MsgMng.getMsgById("crib_living_save_an");
         this._mcPopupMng.openPopup("small",_loc5_,5);
         return undefined;
      }
      var _loc2_ = unescape(utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[this.crib_cur],"name",this.empty_str).toUpperCase());
      if(_loc2_ == "")
      {
         _loc2_ = this.empty_str;
      }
      if(_loc2_ == this.empty_str)
      {
         this._mcRoot.Comm.sendSaveCrib(_loc3_,this._User.createGribXml(_loc2_),1,this.crib_cur);
      }
      else
      {
         this._mcRoot.Comm.sendSaveCrib(_loc3_,this._User.createGribXml(_loc2_),0);
      }
      this.closePopup();
   }
   function nameDuplicate(__new_name)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.crib_cnt)
      {
         _loc3_ = unescape(utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[_loc2_],"name",this.empty_str).toUpperCase());
         if(_loc3_ == "")
         {
            _loc3_ = this.empty_str;
         }
         if(_loc3_ == __new_name && this.crib_cur != null && this.crib_cur != _loc2_)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
}
