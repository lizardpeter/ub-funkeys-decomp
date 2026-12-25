class arkadium.SoundClip
{
   var _bIsPlaying;
   var _bMusic;
   var _cMySoundManager;
   var _mcTarget;
   var _nLoopNumber;
   var _nPauseTime;
   var _nVolume;
   var _sSoundName;
   var _snSound;
   function SoundClip(cMySoundManager)
   {
      this._cMySoundManager = cMySoundManager;
      this._snSound = null;
   }
   function attachSoundInLibrary(sLinkageID, mcTarget, bMusic, nVolume)
   {
      this._sSoundName = sLinkageID;
      this._bMusic = bMusic;
      this._mcTarget = mcTarget;
      this._nPauseTime = 0;
      this._snSound = new Sound(mcTarget);
      this._snSound.attachSound(sLinkageID);
      this.setVol(nVolume);
      this._snSound.onSoundComplete = mx.utils.Delegate.create(this,this.soundComplete);
      this._cMySoundManager[sLinkageID + "Start"] = mx.utils.Delegate.create(this,this.playSound);
      this._cMySoundManager[sLinkageID + "Stop"] = mx.utils.Delegate.create(this,this.stopSound);
   }
   function attachExternalSound(sLinkageID, mcTarget, sURL, bMusic, nVolume)
   {
      this._sSoundName = sLinkageID;
      this._bMusic = bMusic;
      this._mcTarget = mcTarget;
      this._nPauseTime = 0;
      this._snSound = new Sound(mcTarget);
      this._snSound.loadSound(sURL,false);
      this.setVol(nVolume);
      this._snSound.onSoundComplete = mx.utils.Delegate.create(this,this.soundComplete);
      this._cMySoundManager[sLinkageID + "Start"] = mx.utils.Delegate.create(this,this.playSound);
      this._cMySoundManager[sLinkageID + "Stop"] = mx.utils.Delegate.create(this,this.stopSound);
   }
   function setVol(nVolume)
   {
      this._snSound.setVolume(nVolume);
      this._snSound.getVolume();
      this._nVolume = nVolume;
   }
   function getSoundName()
   {
      return this._sSoundName;
   }
   function playSound(nLoopNumber)
   {
      if(nLoopNumber == undefined)
      {
         this._nLoopNumber = 0;
      }
      else
      {
         this._nLoopNumber = nLoopNumber;
      }
      this._snSound.start(this._nPauseTime,0);
      this._bIsPlaying = true;
   }
   function soundComplete()
   {
      this._bIsPlaying = false;
      this._nPauseTime = 0;
      this._nLoopNumber = this._nLoopNumber - 1;
      if(this._bMusic)
      {
         this.playSound();
      }
      else if(this._nLoopNumber > 0)
      {
         this.playSound(this._nLoopNumber);
      }
   }
   function stopSound()
   {
      this._bIsPlaying = false;
      this._snSound.stop();
   }
   function pauseSound()
   {
      this._nPauseTime = this._snSound.position / 1000;
      this.stopSound();
   }
   function setVolume(nVolume)
   {
      if(nVolume > -1 && nVolume < 101)
      {
         this._snSound.setVolume(nVolume);
      }
   }
}
