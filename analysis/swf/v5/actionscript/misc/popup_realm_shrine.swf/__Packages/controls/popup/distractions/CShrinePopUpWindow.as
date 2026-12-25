class controls.popup.distractions.CShrinePopUpWindow extends CSmartPopup
{
   var Message;
   var SOUNDS_DEPTH;
   var _aBtnLabels;
   var _aSoundsFX;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var attachMovie;
   var bottleDepth;
   var bottle_mc;
   var brushPressedDepth;
   var brushReleasedDepth;
   var centerCandle_mc;
   var close_btn;
   var coinDrop_mc;
   var coinLands_sfx;
   var firstCoordX;
   var firstCoordY;
   var init_obj;
   var isFirstTime;
   var leftCandle_mc;
   var lightCandle_sfx;
   var lightMatch_sfx;
   var lighter_mc;
   var message_cls;
   var no_btn;
   var ok_btn;
   var onEnterFrame;
   var playerPays_sfx;
   var popupDepth;
   var popup_mc;
   var rightCandle_mc;
   var shrineKeyListener;
   var sparkle_mc;
   var timeToShowMessage;
   var yes_btn;
   function CShrinePopUpWindow(Void)
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.message_cls = this._mcPopupMng.MsgMng;
      this.init_obj = this._mcPopup.oParams;
      this.bottle_mc = this._mcSmartPopup.bottle_mc;
      this.lighter_mc = this._mcSmartPopup.lighter_mc;
      this.sparkle_mc = this._mcSmartPopup.sparkle_mc;
      this.leftCandle_mc = this._mcSmartPopup.leftCandle_mc;
      this.rightCandle_mc = this._mcSmartPopup.rightCandle_mc;
      this.centerCandle_mc = this._mcSmartPopup.centerCandle_mc;
      this.coinDrop_mc = this._mcSmartPopup.coinDrop_mc;
      this.popup_mc = this._mcSmartPopup.popup_mc;
      this.close_btn = this._mcSmartPopup.close_btn;
      this.no_btn = this._mcSmartPopup.no_btn;
      this.yes_btn = this._mcSmartPopup.yes_btn;
      this.ok_btn = this.popup_mc.ok_btn;
      this.Message = this._mcSmartPopup.Message;
      this.isFirstTime = this.init_obj.firstTime;
      this.timeToShowMessage = 90;
      this.brushReleasedDepth = 1;
      this.brushPressedDepth = 10;
      this.popupDepth = 15;
      this.bottleDepth = 2;
      this.firstCoordY = this.lighter_mc._y;
      this.firstCoordX = this.lighter_mc._x;
      this.coinDrop_mc.gotoAndStop(1);
      this.bottle_mc.swapDepths(this.bottleDepth);
      this.lighter_mc.swapDepths(this.brushReleasedDepth);
      this.popup_mc.swapDepths(this.popupDepth);
      this.sparkle_mc.stop();
      this.sparkle_mc._visible = false;
      this.popup_mc._visible = false;
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      this.centerCandle_mc.flame._alpha = 0;
      this.lighter_mc.flame._alpha = 0;
      this._aBtnLabels.yes_btn = this.message_cls.getMsgById("label_yes");
      this._aBtnLabels.no_btn = this.message_cls.getMsgById("label_no");
      this._aBtnLabels.ok_btn = this.message_cls.getMsgById("label_ok");
      this.lighter_mc._btn.onPress = utils.delegate.DelegateX.create(this,this.onBrushPressed);
      this.lighter_mc._btn.onRelease = utils.delegate.DelegateX.create(this,this.onBrushReleased);
      this.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNo);
      this.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.onYes);
      this.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.onOk);
      this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameFunction);
      this.close_btn._visible = false;
      this._mcPopup._visible = true;
      this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_1"),this.Message);
      this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_donation"),this.popup_mc.label_txt);
      this.setMessage("0",this.popup_mc.coinsNum_txt);
      this.popup_mc.coinsNum_txt.restrict = "0-9";
      this.attachMovie("soundfx_mc","coinLands_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("coinLands_snd",false);
      this._aSoundsFX.push(this.coinLands_sfx);
      this.attachMovie("soundfx_mc","lightCandle_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("lightCandle_snd",false);
      this._aSoundsFX.push(this.lightCandle_sfx);
      this.attachMovie("soundfx_mc","lightMatch_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("lightMatch_snd",false);
      this._aSoundsFX.push(this.lightMatch_sfx);
      this.attachMovie("soundfx_mc","playerPays_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("playerPays_snd",false);
      this._aSoundsFX.push(this.playerPays_sfx);
   }
   function onYes()
   {
      this.setMessage("",this.Message);
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      this.popup_mc._visible = true;
      this.shrineKeyListener = new Object();
      this.shrineKeyListener.onKeyDown = utils.delegate.DelegateX.create(this,this.addEnterPressListener);
      Key.addListener(this.shrineKeyListener);
   }
   function onNo()
   {
      this.closePopup();
   }
   function onOk()
   {
      this.onPopupOk();
      Key.removeListener(this.shrineKeyListener);
   }
   function addEnterPressListener()
   {
      if(Key.getCode() == 13)
      {
         this.onPopupOk();
         Key.removeListener(this.shrineKeyListener);
      }
   }
   function onPopupOk()
   {
      if(this.popup_mc.coinsNum_txt.text == "")
      {
         return undefined;
      }
      this.coinLands_sfx.playSound(1);
      var _loc2_ = Number(this.popup_mc.coinsNum_txt.text);
      if(this._mcRoot.User.getBalance() < _loc2_)
      {
         this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_not_enough_coins",[this.message_cls.getMsgById("coins")]),this.popup_mc.label_txt);
         this.shrineKeyListener = new Object();
         this.shrineKeyListener.onKeyDown = utils.delegate.DelegateX.create(this,this.addEnterPressListener);
         Key.addListener(this.shrineKeyListener);
         return undefined;
      }
      this._mcRoot.User.changeBalance(- _loc2_);
      this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_4"),this.Message);
      this.popup_mc._visible = false;
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      if(this.popup_mc.coinsNum_txt.text != "0")
      {
         this.coinDrop_mc.play();
      }
      this.close_btn._visible = true;
   }
   function onPopupClose()
   {
      this.popup_mc._visible = false;
      Key.removeListener(this.shrineKeyListener);
      delete this.shrineKeyListener;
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
   function onBrushPressed()
   {
      this.lighter_mc.startDrag();
      this.lighter_mc.swapDepths(this.brushPressedDepth);
   }
   function onBrushReleased()
   {
      this.lighter_mc.stopDrag();
      this.lighter_mc._x = this.firstCoordX;
      this.lighter_mc._y = this.firstCoordY;
      this.lighter_mc.swapDepths(this.brushReleasedDepth);
   }
   function showMessageForDonation()
   {
      this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_3"),this.Message);
      this.yes_btn._visible = true;
      this.no_btn._visible = true;
      this.onEnterFrame = null;
   }
   function showLighterFlame()
   {
      this.lighter_mc.flame.gotoAndPlay(1);
      this.lighter_mc.flame._alpha = 100;
      this.lightMatch_sfx.playSound(1);
   }
   function showCenterCandleFlame()
   {
      this.centerCandle_mc.flame._alpha = 100;
      this.lighter_mc.flame._alpha = 100;
      this.sparkle_mc._visible = true;
      this.sparkle_mc.play();
      this.setMessage(this.message_cls.getMsgById("popup_realm_shrine_2"),this.Message);
      this.lightCandle_sfx.playSound(1);
   }
   function setMessage(__str, __txt)
   {
      this.setDefTextFormat(__txt);
      __txt.text = __str.toUpperCase();
   }
   function setDefTextFormat(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function checkLeftHit()
   {
      if(this.leftCandle_mc.flame.hitTest(this.lighter_mc._x,this.lighter_mc._y,true))
      {
         this.showLighterFlame();
         this.onEnterFrame = null;
         this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameForCenterCandle);
      }
   }
   function checkRightHit()
   {
      if(this.rightCandle_mc.flame.hitTest(this.lighter_mc._x,this.lighter_mc._y,true))
      {
         this.showLighterFlame();
         this.onEnterFrame = null;
         this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameForCenterCandle);
      }
   }
   function checkCenterHit()
   {
      if(this.lighter_mc.flame.hitTest(this.centerCandle_mc._x,this.centerCandle_mc._y + 45,true))
      {
         this.showCenterCandleFlame();
         this.onEnterFrame = null;
         this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameForMessageShowing);
      }
   }
   function onEnterFrameFunction()
   {
      this.checkLeftHit();
      this.checkRightHit();
   }
   function onEnterFrameForCenterCandle()
   {
      this.checkCenterHit();
   }
   function onEnterFrameForMessageShowing()
   {
      this.timeToShowMessage--;
      if(this.timeToShowMessage <= 0)
      {
         this.showMessageForDonation();
      }
   }
}
