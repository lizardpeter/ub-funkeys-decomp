class mummy_3d_match.common.SoundManager
{
   var _aExternalMusicList;
   var _aExternalSoundList;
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
   function SoundManager()
   {
      this._aSoundList = new Array();
      this._aExternalSoundList = new Array();
      this._aExternalMusicList = new Array();
   }
   function onInitialize(mcStage, cEventManager, cSharedObjectManager)
   {
      this._cSharedObjectManager = cSharedObjectManager;
      this._cEventManager = cEventManager;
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
      var _loc4_ = this._cSharedObjectManager.loadData("bSoundOn");
      if(_loc4_ == undefined)
      {
         this._cSharedObjectManager.saveData("bSoundOn",true);
      }
      else if(_loc4_ == false)
      {
         this.toggleSoundOn();
      }
      var _loc3_ = this._cSharedObjectManager.loadData("bMusicOn");
      if(_loc3_ == undefined)
      {
         this._cSharedObjectManager.saveData("bMusicOn",true);
      }
      else if(_loc3_ == false)
      {
         this.toggleMusicOn();
      }
   }
   function attachExternalSound(sLinkageID, sURL, bMusic, nVolume)
   {
      var _loc3_ = this.getSoundID(sLinkageID);
      if(_loc3_ != null)
      {
         return _loc3_;
      }
      var _loc2_ = new mummy_3d_match.common.SoundClip(this);
      var _loc4_;
      if(bMusic)
      {
         _loc4_ = this._mcMusicContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length,this._mcMusicContainer.getNextHighestDepth());
         this._aExternalMusicList.push(_loc2_);
      }
      else
      {
         _loc4_ = this._mcSoundContainer.createEmptyMovieClip("_smcSound" + this._aSoundList.length,this._mcSoundContainer.getNextHighestDepth());
         this._aExternalSoundList.push(_loc2_);
      }
      _loc2_.attachExternalSound(sLinkageID,_loc4_,sURL,bMusic,nVolume);
      this[sLinkageID] = new §function()\r\n{\r\n   this.playSound(this._aSoundList.length);\r\n}§();
      this._aSoundList.push(_loc2_);
      return this._aSoundList.length - 1;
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
      var _loc3_ = new mummy_3d_match.common.SoundClip(this);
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
      this._cEventManager.broadcastMessage("TURN_SOUND_OFF");
      var _loc3_ = {ll:0,lr:0,rr:0,rl:0};
      var _loc2_ = 0;
      while(_loc2_ < this._aExternalSoundList.length)
      {
         this._aExternalSoundList[_loc2_]._snSound.setTransform(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this._snGlobalSound.setVolume(0);
      this._bSoundOn = false;
   }
   function turnSoundOn()
   {
      this._cEventManager.broadcastMessage("TURN_SOUND_ON");
      var _loc3_ = {ll:100,lr:0,rr:100,rl:0};
      var _loc2_ = 0;
      while(_loc2_ < this._aExternalSoundList.length)
      {
         this._aExternalSoundList[_loc2_]._snSound.setTransform(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this._snGlobalSound.setVolume(100);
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
      this._cEventManager.broadcastMessage("TURN_MUSIC_OFF");
      var _loc3_ = {ll:0,lr:0,rr:0,rl:0};
      var _loc2_ = 0;
      while(_loc2_ < this._aExternalSoundList.length)
      {
         this._aExternalMusicList[_loc2_]._snSound.setTransform(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this._snGlobalMusic.setVolume(0);
      this._bMusicOn = false;
   }
   function turnMusicOn()
   {
      this._cEventManager.broadcastMessage("TURN_MUSIC_ON");
      var _loc3_ = {ll:100,lr:0,rr:100,rl:0};
      var _loc2_ = 0;
      while(_loc2_ < this._aExternalSoundList.length)
      {
         this._aExternalMusicList[_loc2_]._snSound.setTransform(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this._snGlobalMusic.setVolume(100);
      this._bMusicOn = true;
   }
   function getMusicState()
   {
      return this._bMusicOn;
   }
}
