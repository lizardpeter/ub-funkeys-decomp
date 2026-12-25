package com.mockingbirdgames.views
{
   import com.boostworthy.animation.management.AnimationManager;
   import com.boostworthy.core.EnhancedSprite;
   import com.mockingbirdgames.document.BehaviorInstance;
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.CollisionEvent;
   import com.mockingbirdgames.events.GestureEvent;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.events.RenderEvent;
   import com.mockingbirdgames.events.SpriteEvent;
   import com.mockingbirdgames.physics.IPhysicsObject;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import mx.collections.ArrayCollection;
   import mx.events.CollectionEvent;
   import mx.events.CollectionEventKind;
   import mx.events.PropertyChangeEvent;
   
   public class InstanceView extends EnhancedSprite
   {
      
      private var _points:int = 0;
      
      private var _layerId:String;
      
      private var _objectInstance:ObjectInstance;
      
      private var deathAnimStarted:Boolean = false;
      
      public var tempInvincible:Boolean = false;
      
      public var disposed:Boolean = false;
      
      private var deathAnimFinished:Boolean = false;
      
      public var blackboard:Object = {};
      
      private var behaviors:ArrayCollection = new ArrayCollection();
      
      private var _physicsObject:IPhysicsObject;
      
      private var _health:int = 0;
      
      public var isRicochet:Boolean = false;
      
      private var _facingDirection:Number = 0;
      
      private var animationManager:AnimationManager = new AnimationManager();
      
      private var _objectResource:ObjectResource;
      
      private var sceneManager:SceneManager;
      
      private var oldInvincible:Boolean;
      
      private var _spriteView:SpriteView;
      
      private var _playerFocus:Boolean = false;
      
      private var _id:String;
      
      public var regenerateDelay:Number = 0.5;
      
      public var isRicochetHurtShooter:Boolean = false;
      
      private var _invincible:Boolean = true;
      
      private var _depth:Number = 0;
      
      public var regenerates:int = 0;
      
      public var isBullet:Boolean = false;
      
      public var phoenixObjectResource:ObjectResource = null;
      
      private var syncingPhysics:Boolean = false;
      
      public function InstanceView(param1:SceneManager)
      {
         super();
         this.sceneManager = param1;
         _spriteView = new SpriteView(param1);
         addChild(spriteView);
         rebuildPhysicsObject();
         addEventListener(Event.ADDED,handleAddedToParent,false,0,true);
         addEventListener(InstanceEvent.KILLED,handleInstanceKilled,false,BehaviorEventPriority.DEATH_ANIMATION,true);
         param1.addEventListener(LogicEvent.PRE_LOGIC,redispatchEvent,false,0,true);
         param1.addEventListener(LogicEvent.LOGIC,redispatchEvent,false,0,true);
         param1.addEventListener(LogicEvent.POST_LOGIC,redispatchEvent,false,0,true);
         param1.addEventListener(RenderEvent.PRE_RENDER,redispatchEvent,false,0,true);
         param1.addEventListener(RenderEvent.RENDER,redispatchEvent,false,0,true);
         param1.addEventListener(RenderEvent.POST_RENDER,redispatchEvent,false,0,true);
         param1.physicsManager.addEventListener(CollisionEvent.COLLISION,redispatchEvent,false,0,true);
         param1.addEventListener(LogicEvent.POST_LOGIC,handlePostLogic,false,0,true);
      }
      
      private function handleAnimLooped(param1:SpriteEvent) : void
      {
         deathAnimFinished = true;
         spriteView.removeEventListener(SpriteEvent.ANIMATION_LOOPED,handleAnimLooped);
         spriteView.playbackSpeed = 0;
         spriteView.currentFrame = -1;
      }
      
      public function get spriteView() : SpriteView
      {
         return _spriteView;
      }
      
      private function rebuildPhysicsObject() : void
      {
         if(objectResource)
         {
            physicsObject = sceneManager.physicsManager.createPhysicsObject(id,x,y,objectResource.collisionShape,layerId);
         }
         else
         {
            physicsObject = sceneManager.physicsManager.createPhysicsObject(id,x,y,null,layerId);
         }
         rebuildBehaviors();
      }
      
      private function handleGestureEvent(param1:GestureEvent) : void
      {
         redispatchEvent(param1);
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      public function get invincible() : Boolean
      {
         return _invincible;
      }
      
      public function selfDestruct(param1:Boolean, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         if(param1)
         {
            _loc3_ = dispatchEvent(new InstanceEvent(InstanceEvent.KILLED,this));
            if(_loc3_ == false)
            {
               return;
            }
         }
         if(param2)
         {
            sceneManager.killInstanceView(this);
         }
         else
         {
            sceneManager.removeInstanceView(this);
         }
      }
      
      private function refreshViewFromResource() : void
      {
         if(objectResource)
         {
            phoenixObjectResource = null;
            health = objectResource.health;
            invincible = objectResource.invincible;
            points = objectResource.points;
            spriteView.spriteResource = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(objectResource.spriteResourceId);
            facingDirection = objectResource.facingDirection;
            spriteView.playbackSpeed = objectResource.spritePlaybackSpeed;
            spriteView.showDecorations = true;
            playerFocus = objectResource.playerFocus || (objectInstance ? objectInstance.playerFocus : false);
            rebuildPhysicsObject();
         }
      }
      
      private function handleInstancePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "playerFocus")
         {
            playerFocus = objectInstance.playerFocus || (objectResource ? objectResource.playerFocus : false);
         }
         else if(param1.property == "x")
         {
            x = objectInstance.x;
         }
         else if(param1.property == "y")
         {
            y = objectInstance.y;
         }
         else if(param1.property == "rotation")
         {
            rotation = objectInstance.rotation;
         }
         else if(param1.property == "scaleX")
         {
            scaleX = objectInstance.scaleX;
         }
         else if(param1.property == "scaleY")
         {
            scaleY = objectInstance.scaleY;
         }
         else if(param1.property == "resourceId")
         {
            objectResource = sceneManager.modelLocator.resourceLibrary.getObjectResourceById(objectInstance.resourceId);
         }
         else if(param1.property == "layerId")
         {
            layerId = objectInstance.layerId;
         }
         else if(param1.property == "depth")
         {
            depth = objectInstance.depth;
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         disposed = true;
         objectInstance = null;
         objectResource = null;
         clearBehaviors();
         physicsObject = null;
         spriteView.dispose();
         if(spriteView)
         {
            removeChild(spriteView);
         }
         playerFocus = false;
         sceneManager.removeEventListener(LogicEvent.POST_LOGIC,handlePostLogic);
      }
      
      public function set id(param1:String) : void
      {
         _id = param1;
         physicsObject.id = param1;
      }
      
      public function set invincible(param1:Boolean) : void
      {
         _invincible = param1;
         if(_health <= 0 && !invincible)
         {
            selfDestruct(true,true);
         }
      }
      
      private function handleBehaviorsCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:BehaviorView = null;
         if(param1.kind == CollectionEventKind.ADD)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.items.length)
            {
               addBehaviorAt(param1.items[_loc2_] as BehaviorInstance,param1.location + _loc2_);
               _loc2_++;
            }
         }
         else if(param1.kind == CollectionEventKind.REMOVE)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.items.length)
            {
               removeBehaviorAt(param1.location + _loc2_);
               _loc2_++;
            }
         }
         else if(param1.kind == CollectionEventKind.MOVE)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.items.length)
            {
               _loc3_ = behaviors.removeItemAt(param1.oldLocation + _loc2_) as BehaviorView;
               behaviors.addItemAt(_loc3_,param1.location + _loc2_);
               _loc2_++;
            }
         }
         else if(param1.kind == CollectionEventKind.RESET)
         {
            rebuildBehaviors();
         }
      }
      
      public function get layerId() : String
      {
         return _layerId;
      }
      
      private function restoreInvincible() : void
      {
         if(tempInvincible)
         {
            invincible = oldInvincible;
            animationManager.remove(colorMatrix);
            animationManager.remove(this);
            alpha = 1;
            if(colorMatrix)
            {
               colorMatrix.reset();
            }
            tempInvincible = false;
         }
      }
      
      private function handlePostLogic(param1:LogicEvent) : void
      {
         if(physicsObject)
         {
            super.x = physicsObject.x;
            super.y = physicsObject.y;
            super.rotation = physicsObject.rotation;
         }
         handleDeathTick(param1);
      }
      
      public function get health() : int
      {
         return _health;
      }
      
      public function get physicsObject() : IPhysicsObject
      {
         return _physicsObject;
      }
      
      public function triggerInvincibility(param1:Number = 500) : void
      {
         if(playerFocus)
         {
            param1 = 3000;
         }
         if(!tempInvincible)
         {
            animationManager.pulse(colorMatrix,"hue",0,360,250);
            animationManager.pulse(this,"alpha",0.5,1,250);
            oldInvincible = invincible;
            invincible = true;
            setTimeout(restoreInvincible,param1);
            tempInvincible = true;
         }
      }
      
      public function get objectResource() : ObjectResource
      {
         return _objectResource;
      }
      
      public function get playerFocus() : Boolean
      {
         return _playerFocus;
      }
      
      public function set facingDirection(param1:Number) : void
      {
         _facingDirection = param1;
      }
      
      public function set depth(param1:Number) : void
      {
         _depth = param1;
         applyDepth();
      }
      
      private function clearBehaviors() : void
      {
         var _loc2_:BehaviorView = null;
         var _loc1_:int = 0;
         while(_loc1_ < behaviors.length)
         {
            _loc2_ = BehaviorView(behaviors[_loc1_]);
            _loc2_.dispose();
            _loc1_++;
         }
         deathAnimFinished = false;
         deathAnimStarted = false;
      }
      
      private function rebuildBehaviors() : void
      {
         var _loc1_:int = 0;
         clearBehaviors();
         if(objectResource)
         {
            _loc1_ = 0;
            while(_loc1_ < objectResource.behaviors.length)
            {
               addBehaviorAt(BehaviorInstance(objectResource.behaviors[_loc1_]),_loc1_);
               _loc1_++;
            }
         }
      }
      
      public function set layerId(param1:String) : void
      {
         _layerId = param1;
         sceneManager.moveInstanceViewToItsLayer(this);
         physicsObject.layer = param1;
      }
      
      override public function set scaleX(param1:Number) : void
      {
         super.scaleX = param1;
         if(physicsObject)
         {
            physicsObject.scale = Math.sqrt(Math.abs(scaleX) * Math.abs(scaleY));
         }
         if(physicsObject)
         {
            physicsObject.flip = scaleX < 0;
         }
      }
      
      override public function set scaleY(param1:Number) : void
      {
         super.scaleY = param1;
         if(physicsObject)
         {
            physicsObject.scale = Math.sqrt(Math.abs(scaleX) * Math.abs(scaleY));
         }
      }
      
      public function addBehaviorViewAt(param1:BehaviorView, param2:int) : void
      {
         behaviors.addItemAt(param1,param2);
      }
      
      private function addBehaviorAt(param1:BehaviorInstance, param2:int) : void
      {
         var _loc3_:BehaviorView = new BehaviorView(this,sceneManager);
         _loc3_.behaviorInstance = param1;
         behaviors.addItemAt(_loc3_,param2);
      }
      
      private function refreshViewFromInstance() : void
      {
         if(objectInstance)
         {
            objectResource = sceneManager.modelLocator.resourceLibrary.getObjectResourceById(objectInstance.resourceId);
            x = objectInstance.x;
            y = objectInstance.y;
            rotation = objectInstance.rotation;
            scaleX = objectInstance.scaleX;
            scaleY = objectInstance.scaleY;
            layerId = objectInstance.layerId;
            depth = objectInstance.depth;
            playerFocus = objectInstance.playerFocus || (objectResource ? objectResource.playerFocus : false);
         }
      }
      
      public function set health(param1:int) : void
      {
         var _loc2_:Number = _health;
         _health = param1;
         if(!invincible)
         {
            if(_health <= 0)
            {
               selfDestruct(true,true);
            }
            else if(_health < _loc2_)
            {
               triggerInvincibility();
            }
         }
      }
      
      private function handleInstanceKilled(param1:InstanceEvent) : void
      {
         param1.preventDefault();
         if(!deathAnimStarted && !deathAnimFinished)
         {
            deathAnimStarted = true;
            physicsObject.collidable = false;
         }
      }
      
      public function get depth() : Number
      {
         return _depth;
      }
      
      public function get facingDirection() : Number
      {
         if(spriteView.scaleX < 0)
         {
            return _facingDirection + 180;
         }
         return _facingDirection;
      }
      
      public function set points(param1:int) : void
      {
         _points = param1;
      }
      
      private function removeBehaviorAt(param1:int) : void
      {
         var _loc2_:BehaviorView = BehaviorView(behaviors.removeItemAt(param1));
         _loc2_.dispose();
      }
      
      public function removeBehaviorView(param1:BehaviorView) : void
      {
         behaviors.removeItemAt(behaviors.getItemIndex(param1));
      }
      
      public function set physicsObject(param1:IPhysicsObject) : void
      {
         if(_physicsObject)
         {
            sceneManager.physicsManager.destroyPhysicsObject(_physicsObject);
         }
         _physicsObject = param1;
         if(_physicsObject)
         {
            _physicsObject.x = x;
            _physicsObject.y = y;
            _physicsObject.scale = Math.sqrt(Math.abs(scaleX) * Math.abs(scaleY));
            _physicsObject.flip = scaleX < 0;
            _physicsObject.rotation = rotation;
         }
      }
      
      public function set objectResource(param1:ObjectResource) : void
      {
         if(param1 != _objectResource)
         {
            if(_objectResource)
            {
               _objectResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
               _objectResource.behaviors.removeEventListener(CollectionEvent.COLLECTION_CHANGE,handleBehaviorsCollectionChange);
            }
            _objectResource = param1;
            if(_objectResource)
            {
               _objectResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
               _objectResource.behaviors.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleBehaviorsCollectionChange,false,0,true);
            }
            refreshViewFromResource();
         }
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "health")
         {
            health = objectResource.health;
         }
         else if(param1.property == "invincible")
         {
            invincible = objectResource.invincible;
         }
         else if(param1.property == "points")
         {
            points = objectResource.points;
         }
         else if(param1.property == "spriteResourceId")
         {
            spriteView.spriteResource = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(objectResource.spriteResourceId);
         }
         else if(param1.property == "collisionShape")
         {
            rebuildPhysicsObject();
         }
         else if(param1.property == "facingDirection")
         {
            facingDirection = objectResource.facingDirection;
         }
         else if(param1.property == "spritePlaybackSpeed")
         {
            spriteView.playbackSpeed = objectResource.spritePlaybackSpeed;
         }
         else if(param1.property == "playerFocus")
         {
            playerFocus = objectResource.playerFocus || (objectInstance ? objectInstance.playerFocus : false);
         }
      }
      
      private function handleAddedToParent(param1:Event) : void
      {
         applyDepth();
      }
      
      public function get points() : int
      {
         return _points;
      }
      
      public function set objectInstance(param1:ObjectInstance) : void
      {
         if(_objectInstance != param1)
         {
            if(_objectInstance)
            {
               _objectInstance.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange);
            }
            _objectInstance = param1;
            if(_objectInstance)
            {
               _objectInstance.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange,false,0,true);
            }
            refreshViewFromInstance();
         }
      }
      
      private function handleDeathTick(param1:LogicEvent) : void
      {
         var _loc2_:SpriteResource = null;
         if(deathAnimStarted)
         {
            _loc2_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(objectResource ? objectResource.deathSpriteResourceId : "");
            if(_loc2_ != spriteView.spriteResource)
            {
               spriteView.spriteResource = _loc2_;
               spriteView.playbackSpeed = 1;
               spriteView.playhead = 0;
               spriteView.addEventListener(SpriteEvent.ANIMATION_LOOPED,handleAnimLooped,false,BehaviorEventPriority.DEATH_ANIMATION,true);
               spriteView.showDecorations = false;
            }
            else if(deathAnimFinished)
            {
               deathAnimStarted = false;
               selfDestruct(false,true);
            }
         }
      }
      
      private function redispatchEvent(param1:Event) : void
      {
         if(!disposed && !deathAnimStarted && !deathAnimFinished)
         {
            dispatchEvent(param1);
         }
      }
      
      public function set playerFocus(param1:Boolean) : void
      {
         if(_playerFocus != param1)
         {
            if(_playerFocus)
            {
               sceneManager.removeEventListener(GestureEvent.GESTURE,handleGestureEvent);
            }
            _playerFocus = param1;
            if(_playerFocus)
            {
               sceneManager.addEventListener(GestureEvent.GESTURE,handleGestureEvent,false,0,true);
            }
         }
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
         if(physicsObject)
         {
            physicsObject.x = param1;
         }
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
         if(physicsObject)
         {
            physicsObject.y = param1;
         }
      }
      
      public function get objectInstance() : ObjectInstance
      {
         return _objectInstance;
      }
      
      private function applyDepth() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:DisplayObject = null;
         var _loc4_:Number = NaN;
         var _loc5_:DisplayObject = null;
         var _loc6_:Number = NaN;
         if(parent)
         {
            _loc1_ = 0;
            while(_loc1_ < parent.numChildren)
            {
               _loc2_ = 0;
               while(_loc2_ < parent.numChildren - _loc1_)
               {
                  if(_loc2_ + 1 != parent.numChildren)
                  {
                     _loc3_ = parent.getChildAt(_loc2_);
                     _loc4_ = _loc3_ is InstanceView ? InstanceView(_loc3_).depth : 0;
                     _loc5_ = parent.getChildAt(_loc2_ + 1);
                     _loc6_ = _loc5_ is InstanceView ? InstanceView(_loc5_).depth : 0;
                     if(_loc4_ > _loc6_)
                     {
                        parent.swapChildrenAt(_loc2_,_loc2_ + 1);
                     }
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
         }
      }
      
      override public function set rotation(param1:Number) : void
      {
         super.rotation = param1;
         if(physicsObject)
         {
            physicsObject.rotation = param1;
         }
      }
   }
}

