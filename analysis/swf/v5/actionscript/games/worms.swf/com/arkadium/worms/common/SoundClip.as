package com.arkadium.worms.common
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   import flash.utils.getDefinitionByName;
   
   public class SoundClip
   {
      
      private var _bIsPlaying:Boolean;
      
      private var _channel:SoundChannel;
      
      private var _bMute:Boolean;
      
      private var _nLoopNumber:Number;
      
      private var _sSoundName:String;
      
      private var _nVolume:Number;
      
      private var _nPauseTime:Number;
      
      private var _snSound:Sound;
      
      private var _nSoundType:Number;
      
      public function SoundClip()
      {
         super();
         _snSound = null;
      }
      
      public function playSound(param1:Number = -1, param2:Number = 0) : *
      {
         _nLoopNumber = param2;
         _channel = _snSound.play(_nPauseTime,0);
         if(_channel == null)
         {
            return;
         }
         _channel.addEventListener(Event.SOUND_COMPLETE,soundComplete);
         if(param1 == -1)
         {
            param1 = _nVolume;
         }
         setVol(param1);
         _bIsPlaying = true;
      }
      
      public function getSoundName() : String
      {
         return _sSoundName;
      }
      
      private function onSoundFailed(param1:IOErrorEvent) : void
      {
         trace(" can\'t load sound ");
      }
      
      public function setVol(param1:Number) : *
      {
         var _loc2_:SoundTransform = null;
         _nVolume = param1;
         param1 *= SoundManager.getInstance()._aGlobalSoundTypeVolume[_nSoundType];
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         if(_channel != null)
         {
            if(_bMute)
            {
               param1 = 0;
            }
            _loc2_ = new SoundTransform();
            _loc2_.volume = param1;
            _channel.soundTransform = _loc2_;
         }
      }
      
      public function onSoundLoaded(param1:Event) : *
      {
         _snSound.removeEventListener(Event.COMPLETE,onSoundLoaded);
         setVol(_nVolume);
         SoundManager.getInstance()[_sSoundName + "Start"] = playSound;
         SoundManager.getInstance()[_sSoundName + "Stop"] = stopSound;
      }
      
      public function mute() : *
      {
         _bMute = true;
         var _loc1_:* = _nVolume;
         setVol(0);
         _nVolume = _loc1_;
      }
      
      public function get isMusic() : Boolean
      {
         if(_nSoundType == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get getSoundType() : Number
      {
         return _nSoundType;
      }
      
      public function get isPlaying() : Boolean
      {
         return _bIsPlaying;
      }
      
      public function removeSound() : *
      {
         SoundManager.getInstance()[_sSoundName + "Start"] = null;
         SoundManager.getInstance()[_sSoundName + "Stop"] = null;
         _snSound = null;
      }
      
      public function attachSoundInLibrary(param1:String, param2:Number, param3:Number) : void
      {
         _sSoundName = param1;
         _snSound = createSoundInstance(param1);
         _nSoundType = param2;
         _bIsPlaying = false;
         setVol(param3 / 100);
         _nPauseTime = 0;
         _nLoopNumber = 0;
         _bMute = false;
         SoundManager.getInstance()[_sSoundName + "Start"] = playSound;
         SoundManager.getInstance()[_sSoundName + "Stop"] = stopSound;
      }
      
      public function stopSound() : *
      {
         _bIsPlaying = false;
         if(_channel != null)
         {
            _channel.stop();
         }
      }
      
      private function createSoundInstance(param1:String) : Sound
      {
         var _loc2_:Sound = null;
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         return new _loc3_();
      }
      
      public function get position() : *
      {
         if(_channel != null)
         {
            return _channel.position / _snSound.length;
         }
         return 0;
      }
      
      public function unmute() : *
      {
         _bMute = false;
         setVol(_nVolume);
      }
      
      private function soundComplete(param1:Event) : *
      {
         _bIsPlaying = false;
         _nPauseTime = 0;
         var _loc3_:Number = _nLoopNumber - 1;
         _nLoopNumber = _loc3_;
         if(_nSoundType == 1 || _nLoopNumber > 0)
         {
            _channel.removeEventListener(Event.SOUND_COMPLETE,soundComplete);
            playSound(-1,_nLoopNumber);
         }
      }
      
      public function pauseSound() : *
      {
         _nPauseTime = _channel.position;
         stopSound();
      }
      
      public function attachExternalSound(param1:String, param2:String, param3:Number, param4:Number) : void
      {
         _sSoundName = param1;
         _nSoundType = param3;
         _nPauseTime = 0;
         _bIsPlaying = false;
         _nVolume = param4 / 100;
         _nLoopNumber = 0;
         _bMute = false;
         _snSound = new Sound();
         _snSound.addEventListener(IOErrorEvent.IO_ERROR,onSoundFailed);
         _snSound.addEventListener(Event.COMPLETE,onSoundLoaded);
         _snSound.load(new URLRequest(param2));
      }
   }
}

