class _arkadium_eek.SoundManager
{
   var _aSoundList;
   var _bMusicOn;
   var _bSoundOn;
   var _cEventManager;
   var _cSharedObjectManager;
   var _mcAudioContainer;
   var _mcMusicContainer;
   var _mcSoundContainer;
   var _snGlobalAudio;
   var _snGlobalMusic;
   var _snGlobalSound;
   var root;
   function SoundManager()
   {
      trace("sound manager new");
      this._aSoundList = new Array();
   }
   function onInitialize(mcStage, cEventManager, cSharedObjectManager)
   {
      trace("sound manager onInitialize");
      this._cSharedObjectManager = cSharedObjectManager;
      this._cEventManager = cEventManager;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      if(this._mcAudioContainer == undefined)
      {
         this._mcAudioContainer = mcStage.createEmptyMovieClip("_smcAudioContainer",mcStage.getNextHighestDepth());
         this._mcSoundContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcSoundContainer",mcStage._smcAudioContainer.getNextHighestDepth());
         this._mcMusicContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcMusicContainer",mcStage._smcAudioContainer.getNextHighestDepth());
         this._snGlobalAudio = new Sound(this._mcAudioContainer);
         this._snGlobalSound = new Sound(this._mcSoundContainer);
         this._snGlobalMusic = new Sound(this._mcMusicContainer);
      }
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
      var _loc4_;
      if(bMusic)
      {
         _loc4_ = this._mcMusicContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length,this._mcMusicContainer.getNextHighestDepth());
      }
      else
      {
         _loc4_ = this._mcSoundContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length,this._mcSoundContainer.getNextHighestDepth());
      }
      var _loc3_ = new _arkadium_eek.SoundClip(this);
      _loc3_.attachSoundInLibrary(sLinkageID,_loc4_,bMusic,nVolume);
      this[sLinkageID] = new §function()\r\n{\r\n   this.playSound(this._aSoundList.length);\r\n}§();
      this._aSoundList.push(_loc3_);
      return this._aSoundList.length - 1;
   }
   function getSoundID(sLinkageID)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aSoundList.length)
      {
         if(sLinkageID == this._aSoundList[_loc2_].getSoundName())
         {
            return _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getSoundInstance(sLinkageID)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aSoundList.length)
      {
         if(sLinkageID == this._aSoundList[_loc2_].getSoundName())
         {
            return this._aSoundList[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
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
   function setVolume(nSoundIndex, nVolume)
   {
      this._aSoundList[nSoundIndex].setVol(nVolume);
   }
   function toggleSoundOn()
   {
      if(this._bSoundOn)
      {
         this.turnSoundOff();
      }
      else
      {
         this.turnSoundOn();
      }
      this._cSharedObjectManager.saveData("bSoundOn",this._bSoundOn);
   }
   function turnSoundOff()
   {
      trace("TURN_SOUND_OFF");
      this._cEventManager.broadcastMessage("TURN_SOUND_OFF");
      this._snGlobalSound.setVolume(0);
      this._bSoundOn = false;
   }
   function turnSoundOn()
   {
      trace("TURN_SOUND_ON");
      trace(this.root.User.getSoundFXVolume());
      this._cEventManager.broadcastMessage("TURN_SOUND_ON");
      this._snGlobalSound.setVolume(this.root.User.getSoundFXVolume());
      this._bSoundOn = true;
   }
   function getSoundState()
   {
      return this._bSoundOn;
   }
   function toggleMusicOn()
   {
      if(this._bMusicOn)
      {
         this.turnMusicOff();
      }
      else
      {
         this.turnMusicOn();
      }
      this._cSharedObjectManager.saveData("bMusicOn",this._bMusicOn);
   }
   function turnMusicOff()
   {
      trace("TURN_MUSIC_OFF");
      this._cEventManager.broadcastMessage("TURN_MUSIC_OFF");
      this._snGlobalMusic.setVolume(0);
      this._bMusicOn = false;
   }
   function turnMusicOn()
   {
      trace("TURN_MUSIC_ON");
      trace(this.root.User.getMusicVolume());
      this._cEventManager.broadcastMessage("TURN_MUSIC_ON");
      this._snGlobalMusic.setVolume(this.root.User.getMusicVolume());
      this._bMusicOn = true;
   }
   function getMusicState()
   {
      return this._bMusicOn;
   }
}
