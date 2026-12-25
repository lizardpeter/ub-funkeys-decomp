class TCSoundManager
{
   var Drop_Heavy_Stone_1;
   var Drop_Heavy_Stone_2;
   var Lifting_Stone_Shape_1;
   var Lifting_Stone_Shape_2;
   var Rotating_Stone_Shape_1;
   var Rotating_Stone_Shape_2;
   var bMusicState;
   var bSoundState;
   var backgroundmusic;
   var clickSnd;
   var loseSnd;
   var rApp;
   var rollOverSnd;
   var root;
   var sndGeneralSound;
   var soundController;
   var victorySnd;
   function TCSoundManager(__app)
   {
      this.rApp = __app;
      this.soundController = this.rApp.rDC.soundController;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.init();
   }
   function init(Void)
   {
      trace("CSASound::init");
      trace("root.User.getMusicVolume::" + this.root.User.getMusicVolume());
      trace("root.User.getSoundFXVolume::" + this.root.User.getSoundFXVolume());
      this.soundController.createEmptyMovieClip("generalSound",100);
      this.sndGeneralSound = new Sound(this.soundController.generalSound);
      var _loc2_;
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds1",100);
      this.Lifting_Stone_Shape_1 = new Sound(_loc2_);
      this.Lifting_Stone_Shape_1.attachSound("Lifting_Stone_Shape_1");
      this.Lifting_Stone_Shape_1.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds2",200);
      this.Lifting_Stone_Shape_2 = new Sound(_loc2_);
      this.Lifting_Stone_Shape_2.attachSound("Lifting_Stone_Shape_2");
      this.Lifting_Stone_Shape_2.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds4",400);
      this.Drop_Heavy_Stone_1 = new Sound(_loc2_);
      this.Drop_Heavy_Stone_1.attachSound("Drop_Heavy_Stone_1");
      this.Drop_Heavy_Stone_1.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds5",500);
      this.Drop_Heavy_Stone_2 = new Sound(_loc2_);
      this.Drop_Heavy_Stone_2.attachSound("Drop_Heavy_Stone_2");
      this.Drop_Heavy_Stone_2.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds7",700);
      this.Rotating_Stone_Shape_1 = new Sound(_loc2_);
      this.Rotating_Stone_Shape_1.attachSound("Rotating_Stone_Shape_1");
      this.Rotating_Stone_Shape_1.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds8",800);
      this.Rotating_Stone_Shape_2 = new Sound(_loc2_);
      this.Rotating_Stone_Shape_2.attachSound("Rotating_Stone_Shape_2");
      this.Rotating_Stone_Shape_2.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds10",1000);
      this.rollOverSnd = new Sound(_loc2_);
      this.rollOverSnd.attachSound("rollOverSnd");
      this.rollOverSnd.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds11",1100);
      this.clickSnd = new Sound(_loc2_);
      this.clickSnd.attachSound("clickSnd");
      this.clickSnd.setVolume(this.root.User.getSoundFXVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds12",1200);
      this.loseSnd = new Sound(_loc2_);
      this.loseSnd.attachSound("loseSnd");
      this.loseSnd.setVolume(this.root.User.getMusicVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds13",1300);
      this.victorySnd = new Sound(_loc2_);
      this.victorySnd.attachSound("victorySnd");
      this.victorySnd.setVolume(this.root.User.getMusicVolume());
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("BGMusic",2200);
      this.backgroundmusic = new Sound(_loc2_);
      this.backgroundmusic.attachSound("StnHng_Loop");
      this.backgroundmusic.setVolume(this.root.User.getMusicVolume());
   }
   function playRollOverSnd(Void)
   {
      this.rollOverSnd.start();
   }
   function playClickSnd(Void)
   {
      this.clickSnd.start();
   }
   function turnOnOffMusic(bFlag)
   {
      if(!bFlag)
      {
         this.bMusicState = false;
      }
      else
      {
         this.bMusicState = true;
      }
   }
   function turnOnOffSound(bFlag)
   {
      if(!bFlag)
      {
         this.bSoundState = false;
      }
      else
      {
         this.bSoundState = true;
      }
   }
   function playRandom(soundName)
   {
      var _loc2_ = soundName + "_" + (random(2) + 1);
      this[_loc2_].start();
   }
   function getMusicState(Void)
   {
      return this.bMusicState;
   }
   function getSoundState(Void)
   {
      return this.bSoundState;
   }
}
