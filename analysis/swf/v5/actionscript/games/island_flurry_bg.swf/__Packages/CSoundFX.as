class CSoundFX extends MovieClip
{
   var PATH_SOUND;
   var objDataSet;
   var owner;
   var root;
   var sound_snd;
   var sId = "";
   var volume = 0;
   var nLoops = 1;
   var isLoaded = false;
   var bStartAfterLoading = false;
   function CSoundFX()
   {
      super();
      this.root = _root;
      this.sound_snd = new Sound(this);
      this.sound_snd.owner = this;
      this.sound_snd.onLoad = this.loadedSound;
      this.sound_snd.onSoundComplete = this.completeSound;
      this.sound_snd.setVolume(this.volume);
      this.PATH_SOUND = utils.storages.CStaticStorage != undefined ? String(utils.storages.CStaticStorage.getData("PATH_SOUND","")) : "";
   }
   function init(__id, __ext)
   {
      trace("CSoundFX:init: " + __id);
      if(__id == undefined)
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
      this.volume = __n <= 100 ? (__n >= 0 ? __n : 0) : 100;
      this.sound_snd.setVolume(this.volume);
   }
   function playSound(__loops)
   {
      if(__loops != null)
      {
         this.nLoops = __loops;
      }
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this.sound_snd.setVolume(70);
      }
      else
      {
         this.setVolume(this.root.User.getSoundFXVolume());
      }
      this.stopSound();
      this.sound_snd.start(0,this.nLoops);
   }
   function stopSound(Void)
   {
      this.sound_snd.stop();
   }
   function loadedSound(success)
   {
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
   function getSound(Void)
   {
      return this.sound_snd;
   }
}
