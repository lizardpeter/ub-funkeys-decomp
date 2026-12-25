class CMusic extends MovieClip
{
   var PATH_MUSIC;
   var bStarting;
   var change_volume;
   var curr_volume;
   var onEnterFrame;
   var owner;
   var root;
   var screen;
   var sound_snd;
   var volume = 0;
   function CMusic()
   {
      super();
      this.screen = this._parent;
      this.root = this.screen.root;
      this.sound_snd = new Sound(this);
      this.sound_snd.owner = this;
      this.bStarting = false;
      this.sound_snd.setVolume(0);
      this.sound_snd.onLoad = this.loadedMusic;
      this.PATH_MUSIC = utils.storages.CStaticStorage != undefined ? String(utils.storages.CStaticStorage.getData("PATH_MUSIC","")) : "";
   }
   function init(__link)
   {
      trace("CMusic:init: " + __link);
      if(__link == undefined)
      {
         return undefined;
      }
      this.setVolume(0);
      this.sound_snd.loadSound(this.PATH_MUSIC + __link);
   }
   function getVolume(Void)
   {
      trace("CMusic::getVolume: " + this.volume);
      return this.volume;
   }
   function setVolume(__n)
   {
      if(__n == undefined || __n == this.volume)
      {
         return undefined;
      }
      this.curr_volume = this.sound_snd.getVolume();
      this.volume = __n <= 100 ? (__n >= 0 ? __n : 0) : 100;
      this.change_volume = (this.volume - this.curr_volume) / 10;
      if(this.change_volume != 0)
      {
         if(this.curr_volume == 0 && this.volume > 0 && !this.bStarting)
         {
            this.startMusic();
         }
         this.onEnterFrame = function()
         {
            this.curr_volume += this.change_volume;
            if(Math.abs(this.volume - this.curr_volume) < Math.abs(this.change_volume))
            {
               this.sound_snd.setVolume(this.volume);
               if(this.volume == 0)
               {
                  this.stopMusic();
               }
               this.onEnterFrame = null;
            }
            else
            {
               this.sound_snd.setVolume(this.curr_volume);
            }
         };
      }
   }
   function startMusic(Void)
   {
      CLogger.trace("CMusic:startMusic: " + this);
      this.bStarting = true;
      this.setVolume(this.root.User.getMusicVolume());
      this.sound_snd.stop();
      this.sound_snd.start(0,10000);
      this.bStarting = false;
   }
   function stopMusic(Void)
   {
      trace("CMusic:stopMusic: ");
      this.sound_snd.stop();
      this.bStarting = false;
   }
   function loadedMusic(success)
   {
      trace("CMusic:loadedMusic: " + success);
      if(success == true)
      {
         this.setVolume(0);
         this.owner.startMusic();
      }
      else
      {
         trace("On Load Sound Error!");
      }
   }
}
