package com.arkadium.worms.game
{
   import com.arkadium.worms.common.FlashVars;
   import com.arkadium.worms.common.GUIManager;
   import com.arkadium.worms.common.MochiBot;
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.common.TEAEncryption;
   import com.arkadium.worms.common.VersionDisplay;
   import com.arkadium.worms.game.data.GameSettings;
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol373")]
   public dynamic class MainClip extends MovieClip
   {
      
      public var _smcVersionControl:VersionDisplay;
      
      public var _smcGUIManager:GUIManager;
      
      public function MainClip()
      {
         super();
         onInitialize();
      }
      
      public function initSounds() : *
      {
         var _loc1_:Number = GameSettings.volumeSound;
         SoundManager.getInstance().attachSoundInLibrary("aim_weapon",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("bomb_flying",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("bonus",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("choose_move",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("click_tank",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("end_game",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("game_start",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("hit_target",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("jump",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("tank_shoot",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("your_turn1",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("your_turn2",0,_loc1_);
         SoundManager.getInstance().attachSoundInLibrary("times_up",0,_loc1_);
      }
      
      public function processStartGame() : *
      {
         initSounds();
         _smcGUIManager.onInitialize();
         MochiBot.track(this,FlashVars.getInstance().getData("MochiBotValue"));
         _smcVersionControl._sVersionText += "AS3T.0.3" + "\n";
         _smcVersionControl._sVersionText += "The base version of the worms" + "\n";
      }
      
      public function decryptEncryptedParams() : *
      {
         if(FlashVars.getInstance().getData("params") != null)
         {
            TEAEncryption.getInstance().decryptAndParse(root,FlashVars.getInstance().getData("params"));
         }
      }
      
      public function initFlashVars() : *
      {
         FlashVars.getInstance().initFlashVars(this);
      }
      
      public function onConfigLoaded(param1:Event) : void
      {
         var _loc4_:XML = null;
         var _loc2_:* = new Utility();
         var _loc3_:XML = new XML(param1.target.data);
         for each(_loc4_ in _loc3_.*)
         {
            FlashVars.getInstance().overWriteUndefinedVar(_loc4_.name(),_loc4_);
         }
         processStartGame();
      }
      
      public function onInitialize() : *
      {
         initFlashVars();
         processStartGame();
      }
   }
}

