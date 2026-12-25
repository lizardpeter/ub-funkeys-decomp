class CSmartPopup extends MovieClip
{
   var SOUNDS_DEPTH;
   var _DataMng;
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _aSoundsFX;
   var _bActive;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcScreenMng;
   var _mcSmartPopup;
   var _sfxClick;
   var _sfxOpenPopup;
   function CSmartPopup()
   {
      super();
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._mcPopupMng = CPopupMng(this._mcRoot.popupMng_mc);
      this._mcScreenMng = CScreenMng(this._mcRoot.screenMng_mc);
      this._User = this._mcRoot.User;
      this._MsgMng = this._mcRoot.MsgMng;
      this._DataMng = this._mcRoot.DataMng;
      this._mcSmartPopup = this._parent;
      this._mcPopup = this._mcSmartPopup._parent;
      this._aBtnLabels = new Array();
      this._bActive = true;
      this.initDefSounds();
      this._mcPopupMng.addPopup(this._mcPopup);
   }
   function init(Void)
   {
   }
   function initDefSounds(Void)
   {
      this.SOUNDS_DEPTH = 1000;
      this._aSoundsFX = new Array();
      this.attachMovie("soundfx_mc","_sfxClick",this.SOUNDS_DEPTH + this._aSoundsFX.length);
      this._sfxClick.init("click");
      this._aSoundsFX.push(this._sfxClick);
      this.attachMovie("soundfx_mc","_sfxOpenPopup",this.SOUNDS_DEPTH + this._aSoundsFX.length);
      this._sfxOpenPopup.init("pop_up");
      this._aSoundsFX.push(this._sfxOpenPopup);
   }
   function onClosePopup(Void)
   {
   }
   function closePopup(Void)
   {
      CLogger.trace("SmartPopup:closePopup: " + this._mcPopupMng);
      this.onClosePopup();
      this._mcPopupMng.closePopup(this._mcPopup);
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      this.setDefaultFont(__txt);
      var _loc3_ = String(__btn).split(".");
      var _loc2_ = _loc3_[_loc3_.length - 1];
      if(this._aBtnLabels[_loc2_] != null)
      {
         __txt.text = this._aBtnLabels[_loc2_];
      }
   }
   function setDefaultFont(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function onConnectStatus(flag)
   {
   }
   function onChangeFunkey(oNewFunkey)
   {
   }
}
