class CSoundFX extends MovieClip
{
   var PATH_SOUND;
   var bStartAfterLoading;
   var isLoaded;
   var nLoops;
   var nVEnd;
   var nVStep;
   var objDataSet;
   var onEnterFrame;
   var owner;
   var root;
   var sId;
   var sound_snd;
   var volume;
   function CSoundFX()
   {
      super();
      this.root = _root;
      this.sId = "";
      this.volume = 0;
      this.nVStep = 0;
      this.nVEnd = 0;
      this.nLoops = 1;
      this.isLoaded = false;
      this.bStartAfterLoading = false;
      this.sound_snd = new Sound(this);
      this.sound_snd.owner = this;
      this.sound_snd.onLoad = this.loadedSound;
      this.sound_snd.onSoundComplete = this.completeSound;
      this.sound_snd.setVolume(this.volume);
      this.PATH_SOUND = utils.storages.CStaticStorage != null ? String(utils.storages.CStaticStorage.getData("PATH_SOUND","")) : "";
   }
   function init(__id, __ext)
   {
      trace("CSoundFX:init: " + __id);
      if(__id == null)
      {
         return undefined;
      }
      this.setVolume(0);
      this.sId = __id;
      var _loc2_;
      if(__ext != null && __ext == false)
      {
         this.sound_snd.attachSound(__id);
      }
      else
      {
         this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
         _loc2_ = this.objDataSet.getSoundData(this.sId);
         if(_loc2_ != null)
         {
            this.sound_snd.loadSound(this.PATH_SOUND + _loc2_.url);
         }
      }
   }
   function getSound(Void)
   {
      return this.sound_snd;
   }
   function getVolume(Void)
   {
      return this.volume;
   }
   function setVolume(__n)
   {
      if(__n == null)
      {
         return undefined;
      }
      this.volume = __n <= 100 ? (__n >= 0 ? Math.round(__n) : 0) : 100;
      this.sound_snd.setVolume(this.volume);
   }
   function playSound(__loops)
   {
      this.nLoops = __loops == null ? 1 : __loops;
      var _loc2_;
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this.sound_snd.setVolume(70);
      }
      else
      {
         _loc2_ = this.root.User.getSoundFXVolume();
         if(_loc2_ > 0 && this.nLoops > 1)
         {
            this.fade(this.volume,_loc2_);
         }
         else
         {
            this.setVolume(_loc2_);
         }
      }
      this.sound_snd.stop();
      this.sound_snd.start(0,this.nLoops);
   }
   function stopSound(Void)
   {
      if(this.nLoops == 1 || this.volume == 0)
      {
         this.sound_snd.stop();
      }
      else
      {
         this.fade(this.volume,0);
      }
   }
   function loadedSound(success)
   {
      trace("CSoundFX:loadedSound: " + success);
      if(success == true)
      {
         this.owner.isLoaded = true;
         if(this.owner.bStartAfterLoading == true)
         {
            this.owner.playSound(this.owner.nLoops);
         }
      }
      else
      {
         trace("On Load Sound Error!");
      }
   }
   function completeSound(Void)
   {
      if(this.owner != null && this.owner.nLoops > 1)
      {
         this.owner.playSound();
      }
   }
   function fade(__start, __end)
   {
      this.nVStep = Math.ceil((__start - __end) * 0.1);
      this.nVEnd = __end;
      this.onEnterFrame = function()
      {
         var _loc2_ = this.volume - this.nVStep;
         if(Math.abs(_loc2_ - this.nVEnd) <= Math.abs(this.nVStep))
         {
            this.nVStep = 0;
            this.setVolume(this.nVEnd);
            if(this.nVEnd == 0)
            {
               this.sound_snd.stop();
            }
            this.onEnterFrame = null;
         }
         else
         {
            this.setVolume(_loc2_);
         }
      };
   }
}
