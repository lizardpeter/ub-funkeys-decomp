class controls.popup.CRestorePasswordPopUp extends CSmartPopup
{
   var _MsgMng;
   var _aBtnLabels;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CRestorePasswordPopUp()
   {
      super();
      this._mcPopup.type = "restore_password";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this._mcSmartPopup.msg_txt.setStyle("color",10079487);
      this._mcSmartPopup.msg_txt.setStyle("fontSize",16);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("mm_l_pass");
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.hq_txt.setStyle("color",16777215);
      this._mcSmartPopup.hq_txt.setStyle("fontSize",16);
      this._mcSmartPopup.hq_txt.text = this._MsgMng.getMsgById("mm_c_hq");
      this.setDefaultFont(this._mcSmartPopup.hq_txt);
      this._mcSmartPopup.ha_txt.setStyle("color",16777215);
      this._mcSmartPopup.ha_txt.setStyle("fontSize",16);
      this._mcSmartPopup.ha_txt.text = this._MsgMng.getMsgById("mm_c_ha");
      this.setDefaultFont(this._mcSmartPopup.ha_txt);
      this._mcSmartPopup.pwd_txt.setStyle("color",16777215);
      this._mcSmartPopup.pwd_txt.setStyle("fontSize",16);
      this._mcSmartPopup.pwd_txt.text = this._MsgMng.getMsgById("mm_ha_yourpass");
      this.setDefaultFont(this._mcSmartPopup.pwd_txt);
      this.setDefaultFont(this._mcSmartPopup.correctpwd_txt);
      this.setDefaultFont(this._mcSmartPopup.hintQ_txt);
      this.setDefaultFont(this._mcSmartPopup.hintA_txt);
      this._mcSmartPopup.hintA_txt.restrict = "A-Za-z0-9 ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._aBtnLabels.change_btn = this._MsgMng.getMsgById("mm_c_change");
      this._mcSmartPopup.hintQ_txt.text = this._oParams.hintQ + "?";
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.change_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChangePassword);
      this._mcPopup._visible = true;
   }
   function clickOnChangePassword(Void)
   {
      this._sfxClick.playSound(1);
      this._mcPopupMng.openSmartPopup("change_password",this._oParams);
      this.closePopup();
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      this._mcRoot.Format.noSpaces(this._mcSmartPopup.hintA_txt);
      if(this._mcSmartPopup.hintA_txt.text == this._oParams.hintA)
      {
         this._mcSmartPopup.correctpwd_txt.text = this._oParams.password;
         this._mcSmartPopup.ok_btn.enabled = false;
         this._mcSmartPopup.hintA_txt.selectable = false;
         this._mcRoot.cteateTempFocus();
         this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("mm_ha_ok");
      }
      else
      {
         this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("mm_ha_error");
      }
   }
}
