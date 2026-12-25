package com.arkadium.worms.common
{
   public dynamic class SoundManager
   {
      
      private static var _cInstance:SoundManager;
      
      private var _nSoundTypes:Number = 3;
      
      private var _aSoundTypeOn:Array;
      
      private var _aListOfExternalSoundLists:Array;
      
      private var _oSoundList:Object;
      
      public var _aGlobalSoundTypeVolume:Array;
      
      public function SoundManager()
      {
         super();
         _oSoundList = new Object();
         _aSoundTypeOn = new Array(true,true,true);
         _aGlobalSoundTypeVolume = new Array(1,1,1);
         _aListOfExternalSoundLists = new Array(new Array(),new Array(),new Array());
         onInitialize();
      }
      
      public static function getInstance() : SoundManager
      {
         if(_cInstance == null)
         {
            _cInstance = new SoundManager();
         }
         return _cInstance;
      }
      
      public function turnSoundTypeOn(param1:Number) : void
      {
         var _loc2_:String = null;
         EventManager.getInstance().dispatchEvent(new ProjectEvent("TURN_SOUND_ON",{"_nSoundType":param1}));
         _aGlobalSoundTypeVolume[param1] = 1;
         for(_loc2_ in _oSoundList)
         {
            if(_oSoundList[_loc2_].getSoundType == param1)
            {
               _oSoundList[_loc2_].unmute();
            }
         }
         _aSoundTypeOn[param1] = true;
         SharedObjectManager.getInstance().saveData("_aSoundTypeOn",_aSoundTypeOn);
      }
      
      public function getSoundInstance(param1:String) : SoundClip
      {
         var _loc2_:SoundClip = _oSoundList[param1];
         if(_loc2_ == null)
         {
            _loc2_ = attachSoundInLibrary(param1,false,1);
         }
         return _loc2_;
      }
      
      public function onInitialize() : void
      {
         _aSoundTypeOn = new Array(true,true,true);
         var _loc1_:* = 0;
         while(_loc1_ < _nSoundTypes)
         {
            if(!_aSoundTypeOn[_loc1_])
            {
               turnSoundTypeOff(_loc1_);
            }
            _loc1_++;
         }
      }
      
      public function clampSoundLevel(param1:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > 1)
         {
            param1 = 1;
         }
         return param1;
      }
      
      public function setVolume(param1:String, param2:Number) : void
      {
         var _loc3_:SoundClip = _oSoundList[param1];
         param2 = clampSoundLevel(param2);
         if(_loc3_ != null)
         {
            _loc3_.setVol(param2);
         }
      }
      
      public function getSoundTypeState(param1:Number) : Boolean
      {
         return _aSoundTypeOn[param1];
      }
      
      public function deleteInstance() : *
      {
         if(_cInstance)
         {
            _cInstance = null;
         }
      }
      
      public function setSoundTypeVolume(param1:Number, param2:Number) : void
      {
         param2 = clampSoundLevel(param2);
         _aGlobalSoundTypeVolume[param1] = param2;
      }
      
      public function turnSoundTypeOff(param1:Number) : void
      {
         var _loc2_:String = null;
         EventManager.getInstance().dispatchEvent(new ProjectEvent("TURN_SOUND_OFF",{"_nSoundType":param1}));
         _aGlobalSoundTypeVolume[param1] = 0;
         for(_loc2_ in _oSoundList)
         {
            if(_oSoundList[_loc2_].getSoundType == param1)
            {
               _oSoundList[_loc2_].mute();
            }
         }
         _aSoundTypeOn[param1] = false;
         SharedObjectManager.getInstance().saveData("_aSoundTypeOn",_aSoundTypeOn);
      }
      
      public function removeSound(param1:String) : *
      {
         var _loc2_:SoundClip = _oSoundList[param1];
         if(_loc2_ == null)
         {
            return 0;
         }
         _oSoundList[param1].removeSound();
         delete _oSoundList[param1];
      }
      
      public function attachSoundInLibrary(param1:String, param2:*, param3:Number = 1) : SoundClip
      {
         var _loc4_:SoundClip = _oSoundList[param1];
         if(_loc4_ != null)
         {
            return _loc4_;
         }
         var _loc5_:SoundClip = new SoundClip();
         _loc5_.attachSoundInLibrary(param1,param2,param3);
         _oSoundList[param1] = _loc5_;
         return _loc5_;
      }
      
      public function stopSound(param1:String) : void
      {
         var _loc2_:SoundClip = _oSoundList[param1];
         if(_loc2_ != null)
         {
            _loc2_.stopSound();
         }
      }
      
      public function toggleSoundType(param1:Number) : void
      {
         if(_aSoundTypeOn[param1] == true)
         {
            turnSoundTypeOff(param1);
         }
         else
         {
            turnSoundTypeOn(param1);
         }
      }
      
      public function pauseSound(param1:String) : void
      {
         var _loc2_:SoundClip = _oSoundList[param1];
         if(_loc2_ != null)
         {
            _loc2_.pauseSound();
         }
      }
      
      public function playSound(param1:String, param2:Number = -1, param3:Number = 0) : void
      {
         var _loc4_:SoundClip = _oSoundList[param1];
         if(_loc4_ == null)
         {
            _loc4_ = attachSoundInLibrary(param1,false,param2 == -1 ? 1 : param2);
         }
         _loc4_.playSound(param2,param3);
      }
      
      public function attachExternalSound(param1:String, param2:String, param3:Number, param4:Number) : SoundClip
      {
         var _loc5_:SoundClip = _oSoundList[param1];
         if(_loc5_ != null)
         {
            return _loc5_;
         }
         var _loc6_:SoundClip = new SoundClip();
         _loc6_.attachExternalSound(param1,param2,param3,param4);
         _oSoundList[param1] = _loc6_;
         return _loc6_;
      }
   }
}

