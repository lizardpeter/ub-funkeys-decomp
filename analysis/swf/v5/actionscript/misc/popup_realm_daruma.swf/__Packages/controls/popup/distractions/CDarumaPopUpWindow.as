class controls.popup.distractions.CDarumaPopUpWindow extends CSmartPopup
{
   var Message;
   var SOUNDS_DEPTH;
   var _aBtnLabels;
   var _aSoundsFX;
   var _mcPopup;
   var _mcPopupMng;
   var _mcSmartPopup;
   var attachMovie;
   var bottleDepth;
   var bottle_mc;
   var brushPressedDepth;
   var brushReleasedDepth;
   var brush_mc;
   var close_btn;
   var firstCoordX;
   var firstCoordY;
   var init_obj;
   var isFirstTime;
   var leftEye_mc;
   var message_cls;
   var no_btn;
   var onEnterFrame;
   var openedEye;
   var paintEye_sfx;
   var rightEye_mc;
   var sparkle_mc;
   var sparkle_sfx;
   var startDaruma_sfx;
   var yes_btn;
   function CDarumaPopUpWindow(Void)
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.message_cls = this._mcPopupMng.MsgMng;
      this.init_obj = this._mcPopup.oParams;
      this.bottle_mc = this._mcSmartPopup.bottle_mc;
      this.brush_mc = this._mcSmartPopup.brush_mc;
      this.sparkle_mc = this._mcSmartPopup.sparkle_mc;
      this.leftEye_mc = this._mcSmartPopup.leftEye_mc;
      this.rightEye_mc = this._mcSmartPopup.rightEye_mc;
      this.close_btn = this._mcSmartPopup.close_btn;
      this.yes_btn = this._mcSmartPopup.yes_btn;
      this.no_btn = this._mcSmartPopup.no_btn;
      this.Message = this._mcSmartPopup.Message;
      this.isFirstTime = this.init_obj.firstTime;
      this.openedEye = 0;
      this.brushReleasedDepth = 1;
      this.brushPressedDepth = 10;
      this.bottleDepth = 2;
      this.firstCoordY = this.brush_mc._y;
      this.firstCoordX = this.brush_mc._x;
      this.bottle_mc.swapDepths(this.bottleDepth);
      this.brush_mc.swapDepths(this.brushReleasedDepth);
      this.sparkle_mc.stop();
      this.sparkle_mc._visible = false;
      this.leftEye_mc._alpha = 1;
      this.rightEye_mc._alpha = 1;
      this._aBtnLabels.yes_btn = this.message_cls.getMsgById("label_yes");
      this._aBtnLabels.no_btn = this.message_cls.getMsgById("label_no");
      this.attachMovie("soundfx_mc","startDaruma_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("startDaruma_snd",false);
      this._aSoundsFX.push(this.startDaruma_sfx);
      this.attachMovie("soundfx_mc","sparkle_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("sparkle_snd",false);
      this._aSoundsFX.push(this.sparkle_sfx);
      this.attachMovie("soundfx_mc","paintEye_sfx",this.SOUNDS_DEPTH + this._aSoundsFX.length).init("paintEye_snd",false);
      this._aSoundsFX.push(this.paintEye_sfx);
      this.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.onYesReleased);
      this.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNoReleased);
      this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameFunction);
      if(this.isFirstTime)
      {
         this.brush_mc._btn.onPress = utils.delegate.DelegateX.create(this,this.onBrushPressed);
         this.brush_mc._btn.onRelease = utils.delegate.DelegateX.create(this,this.onBrushReleased);
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_first1"),this.Message);
         this.yes_btn._visible = false;
         this.no_btn._visible = false;
      }
      else
      {
         if(this.init_obj.openedEye == 1)
         {
            this.leftEye_mc._alpha = 100;
         }
         else if(this.init_obj.openedEye == 2)
         {
            this.rightEye_mc._alpha = 100;
         }
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_second1"),this.Message);
         this.yes_btn._visible = true;
         this.no_btn._visible = true;
      }
      this.close_btn._visible = false;
      this._mcPopup._visible = true;
      this.startDaruma_sfx.playSound(1);
   }
   function onYesReleased()
   {
      this.brush_mc._btn.onPress = utils.delegate.DelegateX.create(this,this.onBrushPressed);
      this.brush_mc._btn.onRelease = utils.delegate.DelegateX.create(this,this.onBrushReleased);
      this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_second2"),this.Message);
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
   }
   function onNoReleased()
   {
      this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_second4"),this.Message);
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      this.close_btn._visible = true;
   }
   function clickOnClose(Void)
   {
      this._mcPopupMng.playClickSFX();
      this.closePopup();
   }
   function closePopup(Void)
   {
      this.init_obj.owner_mc[this.init_obj.fun](this.openedEye);
      this._mcPopupMng.closePopup(this._mcPopup);
   }
   function onBrushPressed()
   {
      this.brush_mc.startDrag();
      this.brush_mc.swapDepths(this.brushPressedDepth);
   }
   function onBrushReleased()
   {
      this.brush_mc.stopDrag();
      this.brush_mc._x = this.firstCoordX;
      this.brush_mc._y = this.firstCoordY;
      this.brush_mc.swapDepths(this.brushReleasedDepth);
   }
   function showLeftEye()
   {
      this.paintEye_sfx.playSound(1);
      this.sparkle_sfx.playSound(1);
      this.leftEye_mc._alpha = 100;
      this.sparkle_mc._visible = true;
      this.sparkle_mc.play();
      this.openedEye = 1;
      if(this.isFirstTime)
      {
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_first2"),this.Message);
      }
      else
      {
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_second3"),this.Message);
      }
      this.close_btn._visible = true;
   }
   function showRightEye()
   {
      this.paintEye_sfx.playSound(1);
      this.sparkle_sfx.playSound(1);
      this.rightEye_mc._alpha = 100;
      this.sparkle_mc._x += 54;
      this.sparkle_mc._visible = true;
      this.sparkle_mc.play();
      this.openedEye = 2;
      if(this.isFirstTime)
      {
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_first2"),this.Message);
      }
      else
      {
         this.setMessage(this.message_cls.getMsgById("popup_realm_daruma_second3"),this.Message);
      }
      this.close_btn._visible = true;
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
      if(this.leftEye_mc.hitTest(this.brush_mc._x,this.brush_mc._y,true))
      {
         this.showLeftEye();
         this.onEnterFrame = null;
      }
   }
   function checkRightHit()
   {
      if(this.rightEye_mc.hitTest(this.brush_mc._x,this.brush_mc._y,true))
      {
         this.showRightEye();
         this.onEnterFrame = null;
      }
   }
   function onEnterFrameFunction()
   {
      if(this.isFirstTime)
      {
         this.checkLeftHit();
         this.checkRightHit();
      }
      else if(this.leftEye_mc._alpha == 100)
      {
         this.checkRightHit();
      }
      else
      {
         this.checkLeftHit();
      }
   }
}
