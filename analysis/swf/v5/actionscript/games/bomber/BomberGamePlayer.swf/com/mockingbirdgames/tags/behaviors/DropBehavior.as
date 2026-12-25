package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.document.Document;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.views.BehaviorView;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class DropBehavior extends GestureBehavior
   {
      
      private var nextBulletObject:int = 0;
      
      private var ticksSinceLastDrop:int = 0;
      
      public function DropBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handlePrimaryActionGesture() : void
      {
         var _loc1_:InstanceView = null;
         var _loc2_:Array = null;
         var _loc3_:SpriteResource = null;
         var _loc4_:BehaviorView = null;
         var _loc5_:BulletBehavior = null;
         var _loc6_:Number = NaN;
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:ObjectResource = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(ticksSinceLastDrop > Number(propertyValues.dropDelay))
         {
            ticksSinceLastDrop = 0;
            _loc1_ = new InstanceView(sceneManager);
            _loc1_.id = Document.getUniqueId();
            _loc2_ = getObjectPickerArrayResources("objects");
            if(_loc2_.length > 0)
            {
               if(nextBulletObject >= _loc2_.length)
               {
                  nextBulletObject = 0;
               }
               _loc9_ = _loc2_[nextBulletObject];
               _loc3_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc9_.spriteResourceId);
            }
            if(_loc3_)
            {
               _loc1_.spriteView.spriteResource = _loc3_;
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,_loc3_.collisionShape ? _loc3_.collisionShape : CollisionShape.createRectangle(0,0,_loc3_.frameWidth,_loc3_.frameHeight));
               _loc10_ = _loc3_.frameWidth;
               _loc11_ = _loc3_.frameHeight;
               var _loc13_:int = int(nextBulletObject + 1);
               nextBulletObject = _loc13_;
            }
            else
            {
               _loc1_.spriteView.graphics.beginFill(16777215);
               _loc1_.spriteView.graphics.drawCircle(0,0,4);
               _loc1_.spriteView.graphics.endFill();
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,CollisionShape.createCircle(0,0,4));
               _loc10_ = 8;
               _loc11_ = 8;
            }
            _loc4_ = new BehaviorView(_loc1_,sceneManager);
            _loc5_ = new BulletBehavior(_loc1_,sceneManager);
            _loc4_.behavior = _loc5_;
            _loc5_.velocityX = 0;
            _loc5_.velocityY = 0;
            _loc5_.gravityX = 0;
            _loc5_.gravityY = propertyValues.fallSpeed;
            _loc5_.shooter = instanceView;
            _loc1_.addBehaviorViewAt(_loc4_,0);
            _loc7_ = new Point(0,0);
            _loc8_ = Number(propertyValues.bulletScale);
            if(!_loc8_ || isNaN(_loc8_))
            {
               _loc8_ = 1;
            }
            _loc1_.physicsObject.solid = false;
            _loc1_.x = instanceView.x + _loc7_.x;
            _loc1_.y = instanceView.y + _loc7_.y;
            _loc1_.rotation = instanceView.rotation;
            _loc1_.scaleX = instanceView.scaleX * _loc8_;
            _loc1_.scaleY = instanceView.scaleY * _loc8_;
            _loc1_.spriteView.scaleX = instanceView.spriteView.scaleX;
            _loc1_.depth = -Number.MAX_VALUE;
            _loc1_.layerId = instanceView.layerId;
            sceneManager.addInstanceView(_loc1_);
            playSound("sound",false);
            playAnimation();
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc3_:int = int(ticksSinceLastDrop + 1);
         ticksSinceLastDrop = _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
   }
}

