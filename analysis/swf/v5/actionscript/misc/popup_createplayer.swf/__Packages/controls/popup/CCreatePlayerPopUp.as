class controls.popup.CCreatePlayerPopUp extends CSmartPopup
{
   var _DataMng;
   var _MsgMng;
   var _User;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CCreatePlayerPopUp()
   {
      super();
      this._mcPopup.type = "create_player";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("mm_c_create");
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this._mcSmartPopup.name_lbl.text = this._MsgMng.getMsgById("mm_c_name");
      this._mcSmartPopup.pass1_lbl.text = this._MsgMng.getMsgById("mm_c_pass1");
      this._mcSmartPopup.pass2_lbl.text = this._MsgMng.getMsgById("mm_c_pass2");
      this._mcSmartPopup.hq_lbl.text = this._MsgMng.getMsgById("mm_c_hq");
      this._mcSmartPopup.ha_lbl.text = this._MsgMng.getMsgById("mm_c_ha");
      this.setDefaultFont(this._mcSmartPopup.name_lbl);
      this.setDefaultFont(this._mcSmartPopup.pass1_lbl);
      this.setDefaultFont(this._mcSmartPopup.pass2_lbl);
      this.setDefaultFont(this._mcSmartPopup.hq_lbl);
      this.setDefaultFont(this._mcSmartPopup.ha_lbl);
      this._mcSmartPopup.name_txt.text = "";
      this._mcSmartPopup.name_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.hintA_txt.restrict = "A-Za-z0-9 ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.hintQ_txt.restrict = "A-Za-z0-9 ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this.setDefaultFont(this._mcSmartPopup.password1_txt);
      this.setDefaultFont(this._mcSmartPopup.password2_txt);
      this.setDefaultFont(this._mcSmartPopup.hintA_txt);
      this.setDefaultFont(this._mcSmartPopup.hintQ_txt);
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      Selection.setFocus(this._mcSmartPopup.name_txt);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.name_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.password1_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.hintQ_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.hintA_txt))
      {
         return undefined;
      }
      var _loc4_ = this._mcSmartPopup.name_txt.text.toUpperCase();
      var _loc2_ = this._mcSmartPopup.password1_txt.text.toUpperCase();
      var _loc3_ = this._mcSmartPopup.password2_txt.text.toUpperCase();
      var _loc9_ = this._mcSmartPopup.hintQ_txt.text.toUpperCase();
      var _loc8_ = this._mcSmartPopup.hintA_txt.text.toUpperCase();
      var _loc7_ = "";
      if(_loc4_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_err"),5);
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(this._mcRoot.UserList.getUserBy("name",_loc4_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_dbl"),5);
         this._mcSmartPopup.name_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(this._mcRoot.UserList.getUserBy("gname",_loc4_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_dbl"),5);
         this._mcSmartPopup.name_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(this._DataMng.getNormalFunkeyByName(_loc4_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_fnk"),5);
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(_loc2_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         this._mcSmartPopup.password1_txt.text = "";
         this._mcSmartPopup.password2_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.password1_txt);
         return undefined;
      }
      if(_loc2_.toLowerCase() != _loc3_.toLowerCase())
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass2_err"),5);
         this._mcSmartPopup.password1_txt.text = "";
         this._mcSmartPopup.password2_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.password2_txt);
         return undefined;
      }
      if(_loc9_.length < 1)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_hq_err"),5);
         Selection.setFocus(this._mcSmartPopup.hintQ_txt);
         return undefined;
      }
      if(_loc8_.length < 1)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_ha_err"),5);
         Selection.setFocus(this._mcSmartPopup.hintA_txt);
         return undefined;
      }
      this._User.createPlayerProfile({name:_loc4_,password:_loc2_,savepassword:1,hintQ:_loc9_,hintA:_loc8_,gname:_loc7_});
      this._User.localLogin({name:_loc4_,password:_loc2_,savepassword:1,hintQ:_loc9_,hintA:_loc8_,gname:_loc7_});
      this.closePopup();
   }
}
