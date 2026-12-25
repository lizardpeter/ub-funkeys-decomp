package com.arkadium.dominoes.audio
{
   import flash.media.SoundChannel;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   
   public class Sounds
   {
      
      private static var _instance:Sounds;
      
      private var _timesUp:Times_Up = new Times_Up();
      
      private var channel:SoundChannel = new SoundChannel();
      
      private var _bonesReFilled:Bones_Refilled = new Bones_Refilled();
      
      private var _gameEnd:Game_End_Dominoes = new Game_End_Dominoes();
      
      private var _boneFlying:Bone_Flying = new Bone_Flying();
      
      private var _gameLoop:Back_Loop = new Back_Loop();
      
      private var _boneCanNotMove:Bone_Cannot_Move = new Bone_Cannot_Move();
      
      private var _gameStart:Game_Start_Dominoes = new Game_Start_Dominoes();
      
      private var _clickBone:Click_Bone = new Click_Bone();
      
      private var _yourTurn:Your_Turn = new Your_Turn();
      
      public function Sounds()
      {
         super();
      }
      
      public static function get instance() : Sounds
      {
         if(!_instance)
         {
            _instance = new Sounds();
         }
         return _instance;
      }
      
      public function timesUp() : void
      {
         this._timesUp.play();
      }
      
      public function gameEnd() : void
      {
         this._gameEnd.play();
      }
      
      public function bonesReFilled() : void
      {
         if(this.channel.position == 0 || this.channel.position > this._bonesReFilled.length - 10)
         {
            this.channel = this._bonesReFilled.play(1);
         }
      }
      
      public function yourTurn() : void
      {
         this._yourTurn.play();
      }
      
      public function gameStart() : void
      {
         this._gameStart.play();
      }
      
      public function stopAllSounds() : void
      {
         SoundMixer.stopAll();
      }
      
      public function clickBone() : void
      {
         this._clickBone.play();
      }
      
      public function boneFlying() : void
      {
         this._boneFlying.play();
      }
      
      public function set volume($num:Number) : void
      {
         var _st:SoundTransform = new SoundTransform();
         _st.volume = $num;
         SoundMixer.soundTransform = _st;
      }
      
      public function gameLoop() : void
      {
      }
      
      public function boneCanNotMove() : void
      {
         this._boneCanNotMove.play();
      }
   }
}

