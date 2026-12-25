class whackmouse.SoundController extends _arkadium_eek.SoundManager
{
   static var _cInstance = null;
   var nSoundVolume = 100;
   var nMusicVolume = 100;
   function SoundController()
   {
      super();
   }
   static function getInstance()
   {
      if(!whackmouse.SoundController._cInstance)
      {
         whackmouse.SoundController._cInstance = new whackmouse.SoundController();
      }
      return whackmouse.SoundController._cInstance;
   }
   function SoundControllerRESET()
   {
      trace("delete SoundController");
      delete whackmouse.SoundController._cInstance;
   }
   function onInitialize(mcStage)
   {
      super.onInitialize(mcStage);
      trace("sound controller onInitilialize");
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
      this.nSoundVolume = this.root.User.getSoundFXVolume();
      this.nMusicVolume = this.root.User.getMusicVolume();
      trace("root.User.getMusicVolume::" + this.nMusicVolume);
      trace("root.User.getSoundFXVolume::" + this.nSoundVolume);
      super.attachSoundInLibrary("01_Paw_Hit_Mouse_08.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("01_Paw_Hit_Mouse_10.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("01_Paw_Hit_Mouse_13.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("02_Paw_Miss_Hit_Cheese_03.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("03_Paw_Hit_Cactus_06.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("04_Paw_Hit_HardHat_04.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("06_Click_02.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("07_Rollover_02.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("08_Bonus_Collecting_A_Life_01.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("09_Bonus_Win_Level_02.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("10_Cat_Shriek_ANGRY_01.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("10_Cat_Shriek_ANGRY_03.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("11_MouseTrap.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("dog_bark_new.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("mouse_chewing.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("mouse_scream.wav", false, this.nSoundVolume);
      super.attachSoundInLibrary("spotlight_eyes.wav", false, this.nSoundVolume);
   }
   function turnSoundOn()
   {
      super.turnMusicOn();
      super.turnSoundOn();
   }
   function turnSoundOff()
   {
      super.turnMusicOff();
      super.turnSoundOff();
   }
   function playThemeMusic()
   {
      super.playSoundName("Eek theme.mp3");
   }
   function stopThemeMusic()
   {
      super.stopSound(super.getSoundID("Eek theme.mp3"));
   }
   function playIntroPart(nPart)
   {
      var _loc2_ = ["mouse_chewing.wav", "spotlight_eyes.wav", "mouse_scream.wav"];
      super.playSoundName(_loc2_[nPart]);
   }
   function playMouseHit()
   {
      var _loc2_ = ["01_Paw_Hit_Mouse_08.wav", "01_Paw_Hit_Mouse_10.wav", "01_Paw_Hit_Mouse_13.wav"];
      super.playSoundName(_loc2_[_arkadium_eek.Utility.getRandom(0, _loc2_.length - 1)]);
   }
   function playCatScream()
   {
      var _loc2_ = ["10_Cat_Shriek_ANGRY_01.wav", "10_Cat_Shriek_ANGRY_03.wav"];
      super.playSoundName(_loc2_[_arkadium_eek.Utility.getRandom(0, _loc2_.length - 1)]);
   }
   function playCheeseHit()
   {
      super.playSoundName("02_Paw_Miss_Hit_Cheese_03.wav");
   }
   function playCactusHit()
   {
      super.playSoundName("03_Paw_Hit_Cactus_06.wav");
   }
   function playHardHadHit()
   {
      super.playSoundName("04_Paw_Hit_HardHat_04.wav");
   }
   function playMouseTrapHit()
   {
      super.playSoundName("11_MouseTrap.wav");
   }
   function playIntroScream()
   {
      super.playSoundName("WhackAMouse_INTRO 1.wav");
   }
   function playButtonClick()
   {
      super.playSoundName("06_Click_02.wav");
   }
   function playButtonRollOver()
   {
      super.playSoundName("07_Rollover_02.wav");
   }
   function playRoundWin()
   {
      super.playSoundName("09_Bonus_Win_Level_02.wav");
   }
   function playCheeseLose()
   {
      super.playSoundName("08_Bonus_Collecting_A_Life_01.wav");
   }
   function playDogBark()
   {
      super.playSoundName("dog_bark_new.wav");
   }
}
