class arkadium.SoundManager
{
   var _aSoundList;
   var _bMusicOn;
   var _bSoundOn;
   var _mcAudioContainer;
   var _mcMusicContainer;
   var _mcSoundContainer;
   var _snGlobalAudio;
   var _snGlobalMusic;
   var _snGlobalSound;
   static var getInstance;
   function SoundManager()
   {
      this._aSoundList = new Array();
   }
   function onInitialize(mcStage)
   {
      if(this._mcAudioContainer == undefined)
      {
         this._mcAudioContainer = mcStage.createEmptyMovieClip("_smcAudioContainer",mcStage.getNextHighestDepth());
         this._mcSoundContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcSoundContainer",1);
         this._mcMusicContainer = mcStage._smcAudioContainer.createEmptyMovieClip("_smcMusicContainer",2);
         this._snGlobalAudio = new Sound(this._mcAudioContainer);
         this._snGlobalSound = new Sound(this._mcSoundContainer);
         this._snGlobalMusic = new Sound(this._mcMusicContainer);
      }
      this._bMusicOn = true;
      this._bSoundOn = true;
      if(bSoundOn == undefined)
      {
         bSoundOn = true;
      }
      else if(bSoundOn == false)
      {
         this.toggleSoundOn();
      }
      if(bMusicOn == undefined)
      {
         bMusicOn = true;
      }
      else if(bMusicOn == false)
      {
         this.toggleMusicOn();
      }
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
      var _loc3_ = new arkadium.SoundClip(this);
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
      if(this._bSoundOn)
      {
         arkadium.EventManager.getInstance().broadcastMessage("TURN_SOUND_OFF");
         this._snGlobalSound.setVolume(0);
         this._bSoundOn = false;
      }
      else
      {
         arkadium.EventManager.getInstance().broadcastMessage("TURN_SOUND_ON");
         this._snGlobalSound.setVolume(100);
         this._bSoundOn = true;
         getInstance().playSoundName("clickSound");
      }
      SharedObjectManager.getInstance().saveData("bSoundOn",this._bSoundOn);
   }
   function getSoundState()
   {
      return this._bSoundOn;
   }
   function toggleMusicOn()
   {
      if(this._bMusicOn)
      {
         arkadium.EventManager.getInstance().broadcastMessage("TURN_MUSIC_OFF");
         this._snGlobalMusic.setVolume(0);
         this._bMusicOn = false;
      }
      else
      {
         arkadium.EventManager.getInstance().broadcastMessage("TURN_MUSIC_ON");
         this._snGlobalMusic.setVolume(100);
         this._bMusicOn = true;
         getInstance().playSoundName("clickSound");
      }
      SharedObjectManager.getInstance().saveData("bMusicOn",this._bMusicOn);
   }
   function getMusicState()
   {
      return this._bMusicOn;
   }
   function muteSound(bMute)
   {
      var _loc2_ = !bMute ? 100 : 0;
      this._snGlobalSound.setVolume(_loc2_);
      this._snGlobalMusic.setVolume(_loc2_);
   }
}
