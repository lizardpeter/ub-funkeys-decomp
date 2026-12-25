class com.arkadium.pch.main.CMain
{
   var _MsgMng;
   var _mcRadicaRoot;
   var chatStatus;
   var owner;
   var resultVars;
   var root;
   var spinCount;
   var submitForm;
   var submitURL;
   function CMain(_owner)
   {
      this.owner = _owner;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.resultVars = new XML();
      this.resultVars.onLoad = mx.utils.Delegate.create(this,this.onDataResults);
      this.owner._parent.loaded();
      this.owner._parent.ready();
      this.owner.help_btn._visible = false;
      this._mcRadicaRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._MsgMng = this._mcRadicaRoot.MsgMng;
      this.setMessage(this.owner.oParams.data.help,this.owner.help_mc.help_txt);
      if(this.owner.oParams.is_first == 1)
      {
         this.owner.help_btn._visible = true;
         this.owner.help_mc._visible = false;
      }
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(2);
      this.root.toolBar_mc._visible = false;
      this.initMusic();
      this.owner.exit_btn.onRelease = mx.utils.Delegate.create(this,this.onExitRelease);
      this.owner.help_mc.ok_btn.onRelease = mx.utils.Delegate.create(this,this.onHelpExit);
      this.owner.help_btn.onRelease = mx.utils.Delegate.create(this,this.onHelpRelease);
      this.submitURL = this.owner.regUrl;
      this.spinCount = 0;
      com.arkadium.pch.managers.CControlsManager.setOwner(_owner);
      com.arkadium.pch.managers.CControlsManager.getWheel().init();
      com.arkadium.pch.managers.CControlsManager.getSpinBar().addEventListener(com.arkadium.pch.objects.CSpinBar.CONST_ON_SPIN_BUTTON_CLICK,mx.utils.Delegate.create(this,this.onSpinButtonRelease));
      com.arkadium.pch.managers.CControlsManager.getWheel().addEventListener(com.arkadium.pch.objects.CTokenField.CONST_ON_RESULT,mx.utils.Delegate.create(this,this.onTokenResult));
      com.arkadium.pch.managers.CControlsManager.getPreviewVideo().addEventListener(com.arkadium.pch.objects.CPreviewVideo.CONST_ON_ANIMATION_END,mx.utils.Delegate.create(this,this.onPreviewVideoEnd));
      com.arkadium.pch.managers.CControlsManager.getSpinBar().setEnabled(true);
      com.arkadium.pch.managers.CSoundManager.getInstance().playIntroSound();
   }
   function onHelpRelease()
   {
      this.owner.help_btn._visible = false;
      this.owner.help_mc._visible = true;
   }
   function initMusic(Void)
   {
      var _loc2_ = this.owner.attachMovie("music_mc","music_mc",2364532);
      var _loc3_ = this.root.User._DataMng.getMusicData("ssl");
      _loc2_.init(_loc3_.url);
      _loc2_.startMusic();
      _loc2_.setVolume(this.root.User.getMusicVolume());
      CLogger.trace("SPIN :: music_mc " + _loc2_);
   }
   function onHelpExit()
   {
      this.owner.help_btn._visible = true;
      this.owner.help_mc._visible = false;
   }
   function onExitRelease()
   {
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      this.root.toolBar_mc._visible = true;
      this.root.screenMng_mc.closeScreen(this.owner._parent);
   }
   function onPreviewVideoEnd()
   {
      com.arkadium.pch.managers.CControlsManager.getSpinBar().setEnabled(true);
   }
   function onSpinButtonRelease()
   {
      if(this.spinCount > 0)
      {
         if(!this.owner.popup_mc)
         {
            this.owner.attachMovie("popup_mc","popup_mc",2364537);
         }
         else
         {
            this.owner.popup_mc._visible = true;
         }
         this.owner.popup_mc._x = 158;
         this.owner.popup_mc._y = 127;
         this.owner.popup_mc.close_btn.onRelease = mx.utils.Delegate.create(this,this.onPopupClose);
         this.setMessage(this._MsgMng.getMsgById("ss_room_3_secondclick"),this.owner.popup_mc.congrat_txt);
         return undefined;
      }
      com.arkadium.pch.managers.CControlsManager.getWheel().startRotate();
   }
   function onPopupClose()
   {
      this.owner.popup_mc._visible = false;
   }
   function onTokenResult(evt)
   {
      var _loc2_ = Number(com.arkadium.pch.managers.CControlsManager.getScoresField().text);
      _loc2_ += evt.result;
      com.arkadium.pch.managers.CControlsManager.getScoresField().text = _loc2_.toString();
      com.arkadium.pch.managers.CControlsManager.getFlashLights().play();
      var _loc3_;
      if(this.spinCount < 2)
      {
         _loc3_ = com.arkadium.pch.managers.CMessageManager.getInstance().showSpinAgainMessage();
         _loc3_.score_num = _loc2_;
         _loc3_.setScore(_loc2_);
         this.root.User.changeBalance(_loc2_);
         _loc3_.addEventListener(com.arkadium.pch.objects.messages.CSpinAgainMessage.CONST_ON_SPIN_AGAIN,mx.utils.Delegate.create(this,this.onSpinMessageSpinAgain));
         _loc3_.addEventListener(com.arkadium.pch.objects.messages.CSpinAgainMessage.CONST_ON_REDEEM,mx.utils.Delegate.create(this,this.onSpinMessageRedeem));
      }
      else
      {
         this.onSpinMessageRedeem();
      }
      this.spinCount = this.spinCount + 1;
   }
   function onSpinMessageSpinAgain(evt)
   {
      evt.target.removeMovieClip();
   }
   function onSpinMessageRedeem(evt)
   {
      evt.target.removeMovieClip();
      this.submitForm = com.arkadium.pch.managers.CMessageManager.getInstance().showRegisterMessage();
      this.submitForm.addEventListener(com.arkadium.pch.objects.messages.CRegisterMessage.CONST_ON_SUBMIT_CLICK,mx.utils.Delegate.create(this,this.onRegisterMessageSubmit));
   }
   function onSuccessMessageContinue(evt)
   {
      evt.target.removeMovieClip();
      getURL("javascript:Spinner_Continue()");
   }
   function onRegisterMessageSubmit(evt)
   {
      var _loc3_ = com.arkadium.pch.objects.messages.CRegisterMessage(evt.target).getParams();
      var _loc2_ = new LoadVars();
      _loc2_.username = _loc3_.userName;
      _loc2_.password = _loc3_.password;
      _loc2_.email = _loc3_.email;
      _loc2_.newsletter = _loc3_.newsletter;
      _loc2_.tokens = Number(com.arkadium.pch.managers.CControlsManager.getScoresField().text);
      this.owner.txtURL.text += "before send url = " + this.submitURL + "\n";
      _loc2_.sendAndLoad(this.submitURL,this.resultVars,"POST");
   }
   function onDataResults(success)
   {
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(Number(this.resultVars.firstChild.attributes.code) == 0)
      {
         this.submitForm.removeMovieClip();
         _loc4_ = com.arkadium.pch.managers.CMessageManager.getInstance().showSuccessMessage();
         _loc4_.addEventListener(com.arkadium.pch.objects.messages.CSuccessMessage.CONST_ON_CONTINUE,mx.utils.Delegate.create(this,this.onSuccessMessageContinue));
      }
      else
      {
         _loc3_ = com.arkadium.pch.managers.CMessageManager.getInstance().showAlertMessage();
         _loc2_ = this.resultVars.firstChild.attributes.message;
         _loc3_.setMessage(_loc2_);
      }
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
}
