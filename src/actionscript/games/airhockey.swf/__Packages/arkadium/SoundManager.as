class arkadium.SoundManager
{
   function SoundManager()
   {
      this._aSoundList = new Array();
   }
   function onInitialize(mcStage, cEventManager, cSharedObjectManager) /*: 5 2 4 3 */
   {
      this._cSharedObjectManager = cSharedObjectManager;
      this._cEventManager = cEventManager;
      CLogger.trace("_mcAudioContainer1 " + this._snGlobalSound);
      this._mcAudioContainer = mcStage.createEmptyMovieClip("_smcAudioContainer", mcStage.getNextHighestDepth());
      this._mcSoundContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcSoundContainer", mcStage._smcAudioContainer.getNextHighestDepth());
      this._mcMusicContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcMusicContainer", mcStage._smcAudioContainer.getNextHighestDepth());
      this._snGlobalAudio = new Sound(this._mcAudioContainer);
      this._snGlobalSound = new Sound(this._mcSoundContainer);
      this._snGlobalMusic = new Sound(this._mcMusicContainer);
      CLogger.trace("_mcAudioContainer3 " + this._snGlobalSound);
      this._bMusicOn = true;
      this._bSoundOn = true;
      this.toggleSoundOn();
      this.toggleMusicOn();
   }
   function attachSoundInLibrary(sLinkageID, bMusic, nVolume)
   {
      var _loc2_ = this.getSoundID(sLinkageID);
      if(_loc2_ != null)
      {
         return _loc2_;
      }
      if(bMusic)
      {
         _loc4_ = this._mcMusicContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length, this._mcMusicContainer.getNextHighestDepth());
      }
      else
      {
         _loc4_ = this._mcSoundContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length, this._mcSoundContainer.getNextHighestDepth());
      }
      var _loc3_ = new arkadium.SoundClip(this);
      _loc3_.attachSoundInLibrary(sLinkageID, _loc4_, bMusic, nVolume);
      this[sLinkageID] = new (function()
      {
         this.playSound(this._aSoundList.length);
      })();
      this._aSoundList.push(_loc3_);
      return this._aSoundList.length - 1;
   }
   function getSoundID(sLinkageID)
   {
      for(var _loc2_ = 0; _loc2_ < this._aSoundList.length; _loc2_++)
      {
         if(sLinkageID == this._aSoundList[_loc2_].getSoundName())
         {
            return _loc2_;
         }
      }
      return null;
   }
   function getSoundInstance(sLinkageID)
   {
      for(var _loc2_ = 0; _loc2_ < this._aSoundList.length; _loc2_++)
      {
         if(sLinkageID == this._aSoundList[_loc2_].getSoundName())
         {
            return this._aSoundList[_loc2_];
         }
      }
      return null;
   }
   function playSound(nSoundIndex)
   {
      this._aSoundList[nSoundIndex].playSound();
   }
   function playSoundName(soundName_s)
   {
      this.playSound(this.getSoundID(soundName_s));
   }
   function pauseSound(nSoundIndex)
   {
      this._aSoundList[nSoundIndex].pauseSound();
   }
   function stopSound(nSoundIndex)
   {
      this._aSoundList[nSoundIndex].stopSound();
   }
   function stopSoundName(soundName_s)
   {
      this.stopSound(this.getSoundID(soundName_s));
   }
   function setVolume(nSoundIndex, nVolume)
   {
      this._aSoundList[nSoundIndex].setVol(nVolume);
   }
   function toggleSoundOn()
   {
      this.turnSoundOn();
   }
   function turnSoundOff()
   {
      this._snGlobalSound.setVolume(0);
      this._bSoundOn = false;
   }
   function turnSoundOn()
   {
      this._snGlobalSound.setVolume(100);
      this._bSoundOn = true;
   }
   function getSoundState()
   {
      return this._bSoundOn;
   }
   function toggleMusicOn()
   {
      this.turnMusicOn();
   }
   function turnMusicOff()
   {
      this._snGlobalMusic.setVolume(0);
      this._bMusicOn = false;
   }
   function turnMusicOn()
   {
      this._snGlobalMusic.setVolume(100);
      this._bMusicOn = true;
   }
   function getMusicState()
   {
      return this._bMusicOn;
   }
}
