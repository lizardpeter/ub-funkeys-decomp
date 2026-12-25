package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.Document;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.document.TextResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.SpriteEvent;
   import com.mockingbirdgames.tags.Tag;
   import com.mockingbirdgames.views.InstanceView;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.getTimer;
   
   public class Behavior extends Tag
   {
      
      private static var musicChannel:SoundChannel;
      
      protected var lastMessageTimestamp:int = 0;
      
      protected var sound:Sound;
      
      private var _sceneManager:SceneManager;
      
      protected var soundChannel:SoundChannel;
      
      private var _instanceView:InstanceView;
      
      private var activeSpawns:Array = [];
      
      public function Behavior(param1:InstanceView, param2:SceneManager)
      {
         super();
         _instanceView = param1;
         _sceneManager = param2;
      }
      
      protected function get sceneManager() : SceneManager
      {
         return _sceneManager;
      }
      
      protected function playSoundLooping(param1:String) : void
      {
         if(sceneManager.muteSounds)
         {
            return;
         }
         if(soundChannel)
         {
            return;
         }
         var _loc2_:SoundResource = sceneManager.modelLocator.resourceLibrary.getSoundResourceById(param1);
         if(_loc2_)
         {
            sound = _loc2_.sound;
         }
         else
         {
            sound = null;
         }
         if(sound != null)
         {
            soundChannel = sound.play(0,int.MAX_VALUE,new SoundTransform(sceneManager.sfxVolume));
            soundChannel.addEventListener(Event.SOUND_COMPLETE,handleSoundComplete,false,0,true);
         }
      }
      
      protected function setSoundVolume(param1:Number) : void
      {
         if(soundChannel)
         {
            soundChannel.soundTransform = new SoundTransform(param1 * sceneManager.sfxVolume,soundChannel.soundTransform.pan);
         }
      }
      
      private function refreshActiveSpawns() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < activeSpawns.length)
         {
            if(!sceneManager.isInstanceViewAlive(activeSpawns[_loc1_]))
            {
               activeSpawns.splice(_loc1_,1);
            }
            _loc1_++;
         }
      }
      
      protected function distanceToInstance(param1:InstanceView) : Number
      {
         var _loc2_:Point = new Point(instanceView.x,instanceView.y);
         var _loc3_:Point = new Point(param1.x,param1.y);
         return Point.distance(_loc2_,_loc3_);
      }
      
      protected function findClosestPlayer() : InstanceView
      {
         var _loc4_:InstanceView = null;
         var _loc5_:Point = null;
         var _loc6_:Number = NaN;
         var _loc1_:Point = new Point(instanceView.x,instanceView.y);
         var _loc2_:InstanceView = null;
         var _loc3_:Number = Number.MAX_VALUE;
         for each(_loc4_ in sceneManager.instanceViews)
         {
            if(_loc4_ != instanceView)
            {
               if(_loc4_.playerFocus)
               {
                  _loc5_ = new Point(_loc4_.x,_loc4_.y);
                  _loc6_ = Point.distance(_loc5_,_loc1_);
                  if(_loc6_ < _loc3_)
                  {
                     _loc2_ = _loc4_;
                     _loc3_ = _loc6_;
                  }
               }
            }
         }
         return _loc2_;
      }
      
      protected function setSoundPan(param1:Number) : void
      {
         if(soundChannel)
         {
            soundChannel.soundTransform = new SoundTransform(soundChannel.soundTransform.volume,param1);
         }
      }
      
      protected function playMusic(param1:String) : void
      {
         var _loc2_:Sound = null;
         var _loc3_:SoundResource = null;
         if(sceneManager.muteSounds)
         {
            return;
         }
         if(param1)
         {
            stopMusic();
            _loc3_ = sceneManager.modelLocator.resourceLibrary.getSoundResourceById(param1);
            if(_loc3_)
            {
               _loc2_ = _loc3_.sound;
            }
            else
            {
               _loc2_ = null;
            }
            if(_loc2_)
            {
               musicChannel = _loc2_.play(0,int.MAX_VALUE,new SoundTransform(sceneManager.musicVolume));
            }
         }
      }
      
      protected function stopMusic() : void
      {
         if(musicChannel)
         {
            musicChannel.stop();
         }
         musicChannel = null;
      }
      
      protected function playSoundComplete(param1:String) : void
      {
         var _loc3_:Sound = null;
         var _loc6_:TextResource = null;
         if(sceneManager.muteSounds)
         {
            return;
         }
         var _loc2_:String = propertyValues[param1];
         var _loc4_:SoundResource = sceneManager.modelLocator.resourceLibrary.getSoundResourceById(_loc2_);
         if(_loc4_)
         {
            _loc3_ = _loc4_.sound;
         }
         else
         {
            _loc3_ = null;
         }
         if(_loc3_ != null)
         {
            _loc3_.play(0,0,new SoundTransform(sceneManager.sfxVolume));
         }
         var _loc5_:String = propertyValues[param1 + "text"];
         if(_loc5_)
         {
            _loc6_ = sceneManager.modelLocator.resourceLibrary.getTextResourceById(_loc5_);
            if(_loc6_)
            {
               sceneManager.shout(_loc6_.message,instanceView.x,instanceView.y,_loc6_.color,_loc6_.bold,_loc6_.italic,_loc6_.underline);
            }
         }
      }
      
      protected function getObjectPickerArrayResources(param1:String) : Array
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:Resource = null;
         var _loc2_:Array = [];
         var _loc3_:String = propertyValues[param1];
         if(_loc3_)
         {
            _loc4_ = _loc3_.split(",");
            for each(_loc5_ in _loc4_)
            {
               _loc6_ = sceneManager.modelLocator.resourceLibrary.getObjectResourceById(_loc5_);
               if(_loc6_)
               {
                  _loc2_.push(_loc6_);
               }
            }
         }
         return _loc2_;
      }
      
      protected function get instanceView() : InstanceView
      {
         return _instanceView;
      }
      
      override public function dispose() : void
      {
      }
      
      protected function spawnObject(param1:ObjectResource, param2:Number = 0, param3:Number = 0, param4:Point = null, param5:int = 0) : InstanceView
      {
         if(!param1)
         {
            return null;
         }
         if(param5 > 0)
         {
            refreshActiveSpawns();
            if(activeSpawns.length >= param5)
            {
               return null;
            }
         }
         var _loc6_:InstanceView = new InstanceView(sceneManager);
         _loc6_.id = Document.getUniqueId();
         _loc6_.objectResource = param1;
         activeSpawns.push(_loc6_);
         _loc6_.rotation = instanceView.rotation;
         _loc6_.scaleX = instanceView.scaleX;
         _loc6_.scaleY = instanceView.scaleY;
         _loc6_.layerId = instanceView.layerId;
         var _loc7_:Number = _loc6_.physicsObject.collisionShapeWidth;
         var _loc8_:Number = _loc6_.physicsObject.collisionShapeHeight;
         var _loc9_:Number = instanceView.physicsObject.collisionShapeWidth;
         var _loc10_:Number = instanceView.physicsObject.collisionShapeHeight;
         var _loc11_:Number = Math.max(_loc7_ / 2,_loc8_ / 2);
         _loc11_ = _loc11_ + Math.max(_loc9_ / 2,_loc10_ / 2);
         var _loc12_:Point = Point.polar(_loc11_,(instanceView.rotation + instanceView.facingDirection + param2) / 180 * Math.PI);
         _loc12_.x *= instanceView.scaleX;
         _loc12_.y *= instanceView.scaleY;
         _loc6_.x = instanceView.x + _loc12_.x;
         _loc6_.y = instanceView.y + _loc12_.y;
         var _loc13_:Point = _loc12_.clone();
         _loc13_.normalize(param3);
         _loc6_.physicsObject.velocityX = _loc13_.x;
         _loc6_.physicsObject.velocityY = _loc13_.y;
         if(param4)
         {
            _loc6_.physicsObject.gravityX = param4.x;
            _loc6_.physicsObject.gravityY = param4.y;
         }
         sceneManager.addInstanceView(_loc6_);
         return _loc6_;
      }
      
      private function handleSoundComplete(param1:Event) : void
      {
         sound = null;
         soundChannel = null;
      }
      
      protected function stopSound() : void
      {
         if(soundChannel)
         {
            soundChannel.stop();
         }
         soundChannel = null;
      }
      
      protected function playAnimation(param1:String = "animation", param2:Boolean = false) : void
      {
         var _loc3_:String = propertyValues[param1];
         if(!param2)
         {
            instanceView.spriteView.currentAnimation = _loc3_;
            instanceView.spriteView.playbackSpeed = 1;
            instanceView.spriteView.playhead = 0;
            instanceView.spriteView.addEventListener(SpriteEvent.ANIMATION_LOOPED,handleAnimLooped,false,BehaviorEventPriority.DEFAULT,true);
         }
         else if(instanceView.spriteView.currentAnimation != _loc3_)
         {
            instanceView.spriteView.currentAnimation = _loc3_;
            instanceView.spriteView.playbackSpeed = 1;
            instanceView.spriteView.playhead = 0;
         }
      }
      
      protected function throttleAnimation(param1:String = "animation", param2:Number = 1) : void
      {
         var _loc3_:String = propertyValues[param1];
         if(instanceView.spriteView.currentAnimation == _loc3_)
         {
            instanceView.spriteView.playbackSpeed = param2;
         }
      }
      
      protected function playSound(param1:String, param2:Boolean = true) : void
      {
         var _loc6_:TextResource = null;
         if(sceneManager.muteSounds)
         {
            return;
         }
         if(param2 && Boolean(soundChannel))
         {
            return;
         }
         var _loc3_:String = propertyValues[param1];
         var _loc4_:SoundResource = sceneManager.modelLocator.resourceLibrary.getSoundResourceById(_loc3_);
         if(_loc4_)
         {
            sound = _loc4_.sound;
         }
         else
         {
            sound = null;
         }
         if(sound != null)
         {
            soundChannel = sound.play(0,0,new SoundTransform(sceneManager.sfxVolume));
            soundChannel.addEventListener(Event.SOUND_COMPLETE,handleSoundComplete,false,0,true);
         }
         var _loc5_:String = propertyValues[param1 + "text"];
         if(_loc5_)
         {
            _loc6_ = sceneManager.modelLocator.resourceLibrary.getTextResourceById(_loc5_);
            if(_loc6_)
            {
               if(getTimer() - lastMessageTimestamp > 1000)
               {
                  sceneManager.shout(_loc6_.message,instanceView.x,instanceView.y - instanceView.spriteView.frameHeight / 2,_loc6_.color,_loc6_.bold,_loc6_.italic,_loc6_.underline);
                  lastMessageTimestamp = getTimer();
               }
            }
         }
      }
      
      private function handleAnimLooped(param1:SpriteEvent) : void
      {
         instanceView.spriteView.currentAnimation = "";
      }
   }
}

