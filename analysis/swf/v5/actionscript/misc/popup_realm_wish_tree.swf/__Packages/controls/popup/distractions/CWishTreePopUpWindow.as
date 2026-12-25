class controls.popup.distractions.CWishTreePopUpWindow extends CSmartPopup
{
   var SOUNDS_DEPTH;
   var _aSoundsFX;
   var _mcPopup;
   var _mcPopupMng;
   var _mcSmartPopup;
   var _parent;
   var animation_sfx;
   var attachMovie;
   var init_obj;
   var send_sfx;
   var window_mc;
   var wish_txt;
   function CWishTreePopUpWindow(Void)
   {
      super();
      this.init();
   }
   function init()
   {
      this.init_obj = this._mcPopup.oParams;
      this.window_mc = this._mcSmartPopup.window_mc;
      this.wish_txt = this.window_mc.wish_mc.mes_mc.mes_txt;
      this.setDefaultFont(this.wish_txt);
      this.setMessage(this._mcPopupMng.MsgMng.getMsgById("popup_realm_wish_enter"),this.window_mc.mes_txt);
      this.attachMovie("soundfx_mc","send_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("send_snd",false);
      this._aSoundsFX.push(this.send_sfx);
      this.attachMovie("soundfx_mc","animation_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("animation_snd",false);
      this._aSoundsFX.push(this.animation_sfx);
      this._mcPopup._visible = true;
      _global.setTimeout(this._parent,"play",100);
   }
   function setMessage(__str, __txt)
   {
      this.setDefaultFont(__txt);
      __txt.text = __str.toUpperCase();
   }
   function clickOnOk(Void)
   {
      this.send_sfx.playSound(1);
      if(this.wish_txt.text != "")
      {
         this.window_mc.ok_btn.enabled = false;
         this.window_mc.play();
         this.animation_sfx.playSound(1);
      }
      else
      {
         this._mcPopupMng.openPopup("small",this._mcPopupMng.MsgMng.getMsgById("popup_enter_wishing"),5);
      }
   }
   function setWishFocus(Void)
   {
      Selection.setFocus(this.wish_txt);
   }
   function clickOnClose(Void)
   {
      this._mcPopupMng.playClickSFX();
      this.closePopup();
   }
   function closePopup(Void)
   {
      this.init_obj.owner_mc[this.init_obj.fun]();
      this._mcPopupMng.closePopup(this._mcPopup);
   }
}
