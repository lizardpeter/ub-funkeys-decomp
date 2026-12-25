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
   var sndGeneralSound;
   var soundController;
   var victorySnd;
   function TCSoundManager(__app)
   {
      this.rApp = __app;
      this.soundController = this.rApp.rDC.soundController;
      this.init();
   }
   function init(Void)
   {
      trace("CSASound::init");
      this.soundController.createEmptyMovieClip("generalSound",100);
      this.sndGeneralSound = new Sound(this.soundController.generalSound);
      var _loc2_;
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds1",100);
      this.Lifting_Stone_Shape_1 = new Sound(_loc2_);
      this.Lifting_Stone_Shape_1.attachSound("Lifting_Stone_Shape_1");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds2",200);
      this.Lifting_Stone_Shape_2 = new Sound(_loc2_);
      this.Lifting_Stone_Shape_2.attachSound("Lifting_Stone_Shape_2");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds4",400);
      this.Drop_Heavy_Stone_1 = new Sound(_loc2_);
      this.Drop_Heavy_Stone_1.attachSound("Drop_Heavy_Stone_1");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds5",500);
      this.Drop_Heavy_Stone_2 = new Sound(_loc2_);
      this.Drop_Heavy_Stone_2.attachSound("Drop_Heavy_Stone_2");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds7",700);
      this.Rotating_Stone_Shape_1 = new Sound(_loc2_);
      this.Rotating_Stone_Shape_1.attachSound("Rotating_Stone_Shape_1");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds8",800);
      this.Rotating_Stone_Shape_2 = new Sound(_loc2_);
      this.Rotating_Stone_Shape_2.attachSound("Rotating_Stone_Shape_2");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds10",1000);
      this.rollOverSnd = new Sound(_loc2_);
      this.rollOverSnd.attachSound("rollOverSnd");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds11",1100);
      this.clickSnd = new Sound(_loc2_);
      this.clickSnd.attachSound("clickSnd");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds12",1200);
      this.loseSnd = new Sound(_loc2_);
      this.loseSnd.attachSound("loseSnd");
      _loc2_ = this.soundController.generalSound.createEmptyMovieClip("sounds13",1300);
      this.victorySnd = new Sound(_loc2_);
      this.victorySnd.attachSound("victorySnd");
      this.soundController.createEmptyMovieClip("BGMusic",2200);
      this.backgroundmusic = new Sound(this.soundController.BGMusic);
      this.backgroundmusic.attachSound("StnHng_Loop");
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
         this.backgroundmusic.setVolume(0);
      }
      else
      {
         this.bMusicState = true;
         this.backgroundmusic.setVolume(100);
      }
      this.rApp.saveMusicStateOnUserDisk(Number(this.bMusicState));
   }
   function turnOnOffSound(bFlag)
   {
      if(!bFlag)
      {
         this.bSoundState = false;
         this.sndGeneralSound.setVolume(0);
      }
      else
      {
         this.bSoundState = true;
         this.sndGeneralSound.setVolume(100);
      }
      this.rApp.saveSoundStateOnUserDisk(Number(this.bSoundState));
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
