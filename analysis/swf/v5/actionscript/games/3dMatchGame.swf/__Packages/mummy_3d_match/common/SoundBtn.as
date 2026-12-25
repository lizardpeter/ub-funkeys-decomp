class mummy_3d_match.common.SoundBtn extends MovieClip
{
   var _cSoundManager;
   var _fCurrentWaitingEvent;
   var _sbtMusic;
   function SoundBtn()
   {
      super();
   }
   function onInitialize(cSoundManager)
   {
      this._cSoundManager = cSoundManager;
      if(this._cSoundManager.getSoundState() == false)
      {
         this.setBtnStateOff();
      }
      else
      {
         this.setBtnStateOn();
      }
   }
   function pressSoundBtn()
   {
      trace("pressed");
      this._cSoundManager.toggleSoundOn();
      this._cSoundManager.playSoundName("clickSound");
   }
   function setBtnStateOff()
   {
      this.gotoAndStop("off");
      if(this._fCurrentWaitingEvent != null)
      {
         this._cSoundManager._cEventManager.removeEventListener("TURN_SOUND_OFF",this._fCurrentWaitingEvent);
      }
      this._cSoundManager._cEventManager.addEventListener("TURN_SOUND_ON",this._fCurrentWaitingEvent = mx.utils.Delegate.create(this,this.setBtnStateOn));
      this._sbtMusic.onRelease = mx.utils.Delegate.create(this,this.pressSoundBtn);
      this._sbtMusic.onRollOver = function()
      {
         this._cSoundManager.rolloverSoundStart();
      };
   }
   function setBtnStateOn()
   {
      this.gotoAndStop("on");
      if(this._fCurrentWaitingEvent != null)
      {
         this._cSoundManager._cEventManager.removeEventListener("TURN_SOUND_ON",this._fCurrentWaitingEvent);
      }
      this._cSoundManager._cEventManager.addEventListener("TURN_SOUND_OFF",this._fCurrentWaitingEvent = mx.utils.Delegate.create(this,this.setBtnStateOff));
      this._sbtMusic.onRelease = mx.utils.Delegate.create(this,this.pressSoundBtn);
      this._sbtMusic.onRollOver = function()
      {
         this._cSoundManager.rolloverSoundStart();
      };
   }
}
