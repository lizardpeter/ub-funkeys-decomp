class airhockey.SoundController extends arkadium.SoundManager
{
   static var _cInstance = null;
   function SoundController()
   {
      super();
   }
   static function getInstance()
   {
      if(!airhockey.SoundController._cInstance)
      {
         airhockey.SoundController._cInstance = new airhockey.SoundController();
      }
      return airhockey.SoundController._cInstance;
   }
   static function deleteInstance()
   {
      if(airhockey.SoundController._cInstance)
      {
         delete airhockey.SoundController._cInstance;
         airhockey.SoundController._cInstance = undefined;
         CLogger.trace("SoundController instance deleted.");
      }
   }
   function onInitialize(mcStage)
   {
      super.onInitialize(mcStage);
      airhockey.SoundController.getInstance().turnAmbientOn(true);
      airhockey.SoundController.getInstance().turnSoundOn(true);
      super.attachSoundInLibrary("Puck_Hits_Wall_1.wav", false, 100);
      super.attachSoundInLibrary("Puck_Hits_Wall_2.wav", false, 100);
      super.attachSoundInLibrary("Puck_Hits_Wall_3.wav", false, 100);
      super.attachSoundInLibrary("MalletHitPuck_Soft_01.wav", false, 100);
      super.attachSoundInLibrary("MalletHitPuck_Soft_02.wav", false, 100);
      super.attachSoundInLibrary("MalletHitPuck_Soft_03.wav", false, 100);
      super.attachSoundInLibrary("ready_GO.wav", false, 100);
      super.attachSoundInLibrary("rollover.wav", false, 100);
      super.attachSoundInLibrary("Goal_01.wav", false, 100);
      super.attachSoundInLibrary("Goal_02.wav", false, 100);
      super.attachSoundInLibrary("Goal_03.wav", false, 100);
      super.attachSoundInLibrary("ScoreBoard_Anim_YouLose.wav", false, 100);
      super.attachSoundInLibrary("ScoreBoard_Anim_YouWin.wav", false, 100);
      super.attachSoundInLibrary("sliding_puck.wav", true, 100);
   }
   function turnAmbientOn(bON)
   {
      super.turnMusicOn();
   }
   function turnSoundOn(bON)
   {
      super.turnSoundOn();
   }
   function playReadyGO()
   {
      super.playSoundName("ready_GO.wav");
   }
   function playRollOver()
   {
      super.playSoundName("rollover.wav");
   }
   function playTableChange()
   {
      super.playSoundName("Change_Table_Background_Slide.wav");
   }
   function playCoinSlot()
   {
      super.playSoundName("PLAY_BUTTON_02.wav");
   }
   function playGeneralButton()
   {
      super.playSoundName("Click_Sound_Button_01.wav");
   }
   function playTableButton(bRollover)
   {
      if(bRollover)
      {
         super.playSoundName("Rollover_Sound_Lower_Left_01.wav");
      }
      else
      {
         super.playSoundName("Click_Sound_Lower_Left_01.wav");
      }
   }
   function playRadioButton(bRollover)
   {
      if(bRollover)
      {
         super.playSoundName("Click_Sound_Button_01.wav");
      }
      else
      {
         super.playSoundName("Click_Sound_Radio_Btn_01.wav");
      }
   }
   function playPlayButton()
   {
      super.playSoundName("PLAY_BUTTON_01.wav");
   }
   function playTableGoal()
   {
      var _loc2_ = ["Goal_01.wav", "Goal_02.wav", "Goal_03.wav"];
      super.playSoundName(_loc2_[arkadium.Utility.getRandom(0, _loc2_.length - 1)]);
   }
   function playYouWin()
   {
      super.playSoundName("ScoreBoard_Anim_YouWin.wav");
   }
   function playYouLose()
   {
      super.playSoundName("ScoreBoard_Anim_YouLose.wav");
   }
   function playSliding()
   {
      super.playSoundName("sliding_puck.wav");
   }
   function stopSliding()
   {
      super.stopSoundName("sliding_puck.wav");
   }
   function playPuckWall()
   {
      var _loc2_ = arkadium.Utility.getRandom(1, 3);
      super.playSoundName("Puck_Hits_Wall_" + _loc2_ + ".wav");
   }
   function playMalletHitPuck()
   {
      super.playSoundName("MalletHitPuck_Soft_0" + arkadium.Utility.getRandom(1, 3) + ".wav");
   }
   function playMalletDrop()
   {
      super.playSoundName("Mallet_Dropping_0" + arkadium.Utility.getRandom(1, 8) + ".wav");
   }
   function playScoreDigit()
   {
      super.playSoundName("Score_Scoreboard_04.wav");
   }
   function playScoreCrowd(bPlayer)
   {
      if(bPlayer)
      {
         super.playSoundName("Score_Crowd_Cheer_0" + arkadium.Utility.getRandom(1, 3) + ".wav");
      }
      else
      {
         super.playSoundName("Score_Crowd_Boo_0" + arkadium.Utility.getRandom(1, 4) + ".wav");
      }
   }
   function playBoo()
   {
      super.stopSoundName("Boo_Btn_Crowd_01.wav");
      super.playSoundName("Boo_Btn_Crowd_01.wav");
   }
}
