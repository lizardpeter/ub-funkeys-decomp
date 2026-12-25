package com.mockingbirdgames.document
{
   import mx.events.CollectionEvent;
   
   public class ResourceLibraryDocument extends Document
   {
      
      private var _textResources:TextResourceCollection = new TextResourceCollection();
      
      private var _spriteResources:SpriteResourceCollection = new SpriteResourceCollection();
      
      private var _goalResources:GoalResourceCollection = new GoalResourceCollection();
      
      private var _backgroundResources:BackgroundResourceCollection = new BackgroundResourceCollection();
      
      private var soundIdCache:Object = {};
      
      private var _objectResources:ObjectResourceCollection = new ObjectResourceCollection();
      
      private var _behaviorResources:BehaviorResourceCollection = new BehaviorResourceCollection();
      
      private var _soundResources:SoundResourceCollection = new SoundResourceCollection();
      
      public function ResourceLibraryDocument()
      {
         super();
         soundResources.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleSoundResourcesCollectionChange,false,0,true);
      }
      
      public function copyObjectResourceInto(param1:ObjectResource) : ObjectResource
      {
         var _loc2_:ObjectResource = param1.clone() as ObjectResource;
         _loc2_.id = getUniqueId();
         objectResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function getBackgroundResourceById(param1:String) : BackgroundResource
      {
         var _loc2_:BackgroundResource = null;
         for each(_loc2_ in backgroundResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get textResources() : TextResourceCollection
      {
         return _textResources;
      }
      
      public function copySoundResourceInto(param1:SoundResource) : SoundResource
      {
         var _loc2_:SoundResource = param1.clone() as SoundResource;
         _loc2_.id = getUniqueId();
         soundResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function createObjectResource(param1:String = null) : ObjectResource
      {
         var _loc2_:ObjectResource = new ObjectResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         objectResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function getTextResourceById(param1:String) : TextResource
      {
         var _loc2_:TextResource = null;
         for each(_loc2_ in textResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function copySpriteResourceInto(param1:SpriteResource) : SpriteResource
      {
         var _loc2_:SpriteResource = param1.clone() as SpriteResource;
         _loc2_.id = getUniqueId();
         spriteResources.addItem(_loc2_);
         return _loc2_;
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         var _loc5_:XML = null;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc8_:XML = null;
         var _loc9_:BackgroundResource = null;
         var _loc10_:BackgroundResource = null;
         var _loc11_:BehaviorResource = null;
         var _loc12_:BehaviorResource = null;
         var _loc13_:GoalResource = null;
         var _loc14_:GoalResource = null;
         var _loc15_:ObjectResource = null;
         var _loc16_:ObjectResource = null;
         var _loc17_:SoundResource = null;
         var _loc18_:SoundResource = null;
         var _loc19_:SpriteResource = null;
         var _loc20_:SpriteResource = null;
         var _loc21_:TextResource = null;
         var _loc22_:TextResource = null;
         super.readFromXml(param1);
         for each(_loc2_ in param1.background)
         {
            _loc9_ = new BackgroundResource();
            _loc9_.readFromXml(_loc2_);
            if(_loc9_.id)
            {
               _loc10_ = getBackgroundResourceById(_loc9_.id);
               if(_loc10_)
               {
                  backgroundResources.removeItemAt(backgroundResources.getItemIndex(_loc10_));
               }
               backgroundResources.addItem(_loc9_);
            }
         }
         for each(_loc3_ in param1.behavior)
         {
            _loc11_ = new BehaviorResource();
            _loc11_.readFromXml(_loc3_);
            if(_loc11_.id)
            {
               _loc12_ = getBehaviorResourceById(_loc11_.id);
               if(_loc12_)
               {
                  behaviorResources.removeItemAt(behaviorResources.getItemIndex(_loc12_));
               }
               behaviorResources.addItem(_loc11_);
            }
         }
         for each(_loc4_ in param1.goal)
         {
            _loc13_ = new GoalResource();
            _loc13_.readFromXml(_loc4_);
            if(_loc13_.id)
            {
               _loc14_ = getGoalResourceById(_loc13_.id);
               if(_loc14_)
               {
                  goalResources.removeItemAt(goalResources.getItemIndex(_loc14_));
               }
               goalResources.addItem(_loc13_);
            }
         }
         for each(_loc5_ in param1.object)
         {
            _loc15_ = new ObjectResource();
            _loc15_.readFromXml(_loc5_);
            if(_loc15_.id)
            {
               _loc16_ = getObjectResourceById(_loc15_.id);
               if(_loc16_)
               {
                  objectResources.removeItemAt(objectResources.getItemIndex(_loc16_));
               }
               objectResources.addItem(_loc15_);
            }
         }
         for each(_loc6_ in param1.sound)
         {
            _loc17_ = new SoundResource();
            _loc17_.readFromXml(_loc6_);
            if(_loc17_.id)
            {
               _loc18_ = getSoundResourceById(_loc17_.id);
               if(_loc18_)
               {
                  soundResources.removeItemAt(soundResources.getItemIndex(_loc18_));
               }
               soundResources.addItem(_loc17_);
            }
         }
         for each(_loc7_ in param1.sprite)
         {
            _loc19_ = new SpriteResource();
            _loc19_.readFromXml(_loc7_);
            if(_loc19_.id)
            {
               _loc20_ = getSpriteResourceById(_loc19_.id);
               if(_loc20_)
               {
                  spriteResources.removeItemAt(spriteResources.getItemIndex(_loc20_));
               }
               spriteResources.addItem(_loc19_);
            }
         }
         for each(_loc8_ in param1.text)
         {
            _loc21_ = new TextResource();
            _loc21_.readFromXml(_loc8_);
            if(_loc21_.id)
            {
               _loc22_ = getTextResourceById(_loc21_.id);
               if(_loc22_)
               {
                  textResources.removeItemAt(textResources.getItemIndex(_loc22_));
               }
               textResources.addItem(_loc21_);
            }
         }
      }
      
      public function get goalResources() : GoalResourceCollection
      {
         return _goalResources;
      }
      
      public function copyBehaviorResourceInto(param1:BehaviorResource) : BehaviorResource
      {
         var _loc2_:BehaviorResource = param1.clone() as BehaviorResource;
         _loc2_.id = getUniqueId();
         behaviorResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function copyGoalResourceInto(param1:GoalResource) : GoalResource
      {
         var _loc2_:GoalResource = param1.clone() as GoalResource;
         _loc2_.id = getUniqueId();
         goalResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function get backgroundResources() : BackgroundResourceCollection
      {
         return _backgroundResources;
      }
      
      public function getSpriteResourceById(param1:String) : SpriteResource
      {
         var _loc2_:SpriteResource = null;
         for each(_loc2_ in spriteResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function createBehaviorResource(param1:String = null) : BehaviorResource
      {
         var _loc2_:BehaviorResource = new BehaviorResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         behaviorResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function createGoalResource(param1:String = null) : GoalResource
      {
         var _loc2_:GoalResource = new GoalResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         goalResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function createSpriteResource(param1:String = null) : SpriteResource
      {
         var _loc2_:SpriteResource = new SpriteResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         spriteResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function get spriteResources() : SpriteResourceCollection
      {
         return _spriteResources;
      }
      
      public function createSoundResource(param1:String = null) : SoundResource
      {
         var _loc2_:SoundResource = new SoundResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         soundResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function getObjectResourceById(param1:String) : ObjectResource
      {
         var _loc2_:ObjectResource = null;
         for each(_loc2_ in objectResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get soundResources() : SoundResourceCollection
      {
         return _soundResources;
      }
      
      public function getGoalResourceById(param1:String) : GoalResource
      {
         var _loc2_:GoalResource = null;
         for each(_loc2_ in goalResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function handleSoundResourcesCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:SoundResource = null;
         soundIdCache = {};
         for each(_loc2_ in soundResources)
         {
            soundIdCache[_loc2_.id] = _loc2_;
         }
      }
      
      public function get objectResources() : ObjectResourceCollection
      {
         return _objectResources;
      }
      
      public function getBehaviorResourceById(param1:String) : BehaviorResource
      {
         var _loc2_:BehaviorResource = null;
         for each(_loc2_ in behaviorResources)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function copyTextResourceInto(param1:TextResource) : TextResource
      {
         var _loc2_:TextResource = param1.clone() as TextResource;
         _loc2_.id = getUniqueId();
         textResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function copyBackgroundResourceInto(param1:BackgroundResource) : BackgroundResource
      {
         var _loc2_:BackgroundResource = param1.clone() as BackgroundResource;
         _loc2_.id = getUniqueId();
         backgroundResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function getResourceById(param1:String) : Resource
      {
         var _loc2_:Resource = null;
         _loc2_ = getBackgroundResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getBehaviorResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getGoalResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getObjectResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getSoundResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getSpriteResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = getTextResourceById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function createBackgroundResource(param1:String = null) : BackgroundResource
      {
         var _loc2_:BackgroundResource = new BackgroundResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         backgroundResources.addItem(_loc2_);
         return _loc2_;
      }
      
      public function getSoundResourceById(param1:String) : SoundResource
      {
         var _loc2_:SoundResource = null;
         if(param1)
         {
            if(Boolean(soundIdCache) && Boolean(soundIdCache[param1]))
            {
               return soundIdCache[param1];
            }
            for each(_loc2_ in soundResources)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function get behaviorResources() : BehaviorResourceCollection
      {
         return _behaviorResources;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:BackgroundResource = null;
         var _loc3_:BehaviorResource = null;
         var _loc4_:GoalResource = null;
         var _loc5_:ObjectResource = null;
         var _loc6_:SoundResource = null;
         var _loc7_:SpriteResource = null;
         var _loc8_:TextResource = null;
         var _loc9_:XML = null;
         var _loc10_:XML = null;
         var _loc11_:XML = null;
         var _loc12_:XML = null;
         var _loc13_:XML = null;
         var _loc14_:XML = null;
         var _loc15_:XML = null;
         super.writeToXml(param1);
         for each(_loc2_ in backgroundResources)
         {
            _loc9_ = <background/>;
            _loc2_.writeToXml(_loc9_);
            param1.appendChild(_loc9_);
         }
         for each(_loc3_ in behaviorResources)
         {
            _loc10_ = <behavior/>;
            _loc3_.writeToXml(_loc10_);
            param1.appendChild(_loc10_);
         }
         for each(_loc4_ in goalResources)
         {
            _loc11_ = <goal/>;
            _loc4_.writeToXml(_loc11_);
            param1.appendChild(_loc11_);
         }
         for each(_loc5_ in objectResources)
         {
            _loc12_ = <object/>;
            _loc5_.writeToXml(_loc12_);
            param1.appendChild(_loc12_);
         }
         for each(_loc6_ in soundResources)
         {
            _loc13_ = <sound/>;
            _loc6_.writeToXml(_loc13_);
            param1.appendChild(_loc13_);
         }
         for each(_loc7_ in spriteResources)
         {
            _loc14_ = <sprite/>;
            _loc7_.writeToXml(_loc14_);
            param1.appendChild(_loc14_);
         }
         for each(_loc8_ in textResources)
         {
            _loc15_ = <text/>;
            _loc8_.writeToXml(_loc15_);
            param1.appendChild(_loc15_);
         }
      }
      
      public function createTextResource(param1:String = null) : TextResource
      {
         var _loc2_:TextResource = new TextResource();
         _loc2_.id = param1 ? param1 : getUniqueId();
         textResources.addItem(_loc2_);
         return _loc2_;
      }
   }
}

