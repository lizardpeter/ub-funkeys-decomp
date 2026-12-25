class arkadium.MusicBtn extends MovieClip
{
   var _cSoundManager;
   var _fCurrentWaitingEvent;
   var _sbtMusic;
   var _smcPic;
   function MusicBtn()
   {
      super();
      this.onInitialize(game.MainRadica.getInstance()._cSoundManager);
   }
   function onInitialize(cSoundManager)
   {
      this._cSoundManager = cSoundManager;
      if(this._cSoundManager.getMusicState() == false)
      {
         this.setBtnStateOff();
      }
      else
      {
         this.setBtnStateOn();
      }
   }
   function delegateBtnEvents()
   {
      this._sbtMusic.onRelease = mx.utils.Delegate.create(this,this.pressSoundBtn);
      this._sbtMusic.onReleaseOutside = mx.utils.Delegate.create(this,this.btnMusicOut);
      this._sbtMusic.onRollOver = mx.utils.Delegate.create(this,this.btnMusicRoll);
      this._sbtMusic.onRollOut = mx.utils.Delegate.create(this,this.btnMusicOut);
      this._sbtMusic.onPress = mx.utils.Delegate.create(this,this.btnMusicPress);
   }
   function btnMusicRoll()
   {
      this._smcPic.gotoAndStop(2);
   }
   function btnMusicOut()
   {
      this._smcPic.gotoAndStop(1);
   }
   function btnMusicPress()
   {
      this._smcPic.gotoAndStop(3);
   }
   function pressSoundBtn()
   {
      this._smcPic.gotoAndStop(1);
      this._cSoundManager.toggleMusicOn();
   }
   function setBtnStateOff()
   {
      this._cSoundManager.getMusicState() != false ? this.gotoAndStop("off") : this.gotoAndStop("off");
      if(this._fCurrentWaitingEvent != null)
      {
         this._cSoundManager._cEventManager.removeEventListener("TURN_MUSIC_OFF",this._fCurrentWaitingEvent);
      }
      this._cSoundManager._cEventManager.addEventListener("TURN_MUSIC_ON",this._fCurrentWaitingEvent = mx.utils.Delegate.create(this,this.setBtnStateOn));
      this._sbtMusic.onRelease = mx.utils.Delegate.create(this,this.pressSoundBtn);
      this._sbtMusic.onRollOver = function()
      {
         this._cSoundManager.rolloverSoundStart();
      };
   }
   function setBtnStateOn()
   {
      this._cSoundManager.getMusicState() != false ? this.gotoAndStop("on") : this.gotoAndStop("on");
      if(this._fCurrentWaitingEvent != null)
      {
         this._cSoundManager._cEventManager.removeEventListener("TURN_MUSIC_ON",this._fCurrentWaitingEvent);
      }
      this._cSoundManager._cEventManager.addEventListener("TURN_MUSIC_OFF",this._fCurrentWaitingEvent = mx.utils.Delegate.create(this,this.setBtnStateOff));
      this._sbtMusic.onRelease = mx.utils.Delegate.create(this,this.pressSoundBtn);
      this._sbtMusic.onRollOver = function()
      {
         this._cSoundManager.rolloverSoundStart();
      };
   }
}
