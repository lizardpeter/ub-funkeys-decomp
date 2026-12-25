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
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class ShootBulletsBehavior extends GestureBehavior
   {
      
      private var ticksSinceLastShot:int = 0;
      
      private var nextBulletObject:int = 0;
      
      public function ShootBulletsBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
      
      override protected function handleSecondaryActionGesture() : void
      {
         var _loc1_:InstanceView = null;
         var _loc2_:Array = null;
         var _loc3_:SpriteResource = null;
         var _loc4_:BehaviorView = null;
         var _loc5_:BulletBehavior = null;
         var _loc6_:Point = null;
         var _loc7_:Matrix = null;
         var _loc8_:Point = null;
         var _loc9_:Number = NaN;
         var _loc10_:ObjectResource = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         super.handleSecondaryActionGesture();
         if(ticksSinceLastShot > Number(propertyValues.delay))
         {
            ticksSinceLastShot = 0;
            _loc1_ = new InstanceView(sceneManager);
            _loc1_.id = Document.getUniqueId();
            _loc2_ = getObjectPickerArrayResources("objects");
            if(_loc2_.length > 0)
            {
               if(nextBulletObject >= _loc2_.length)
               {
                  nextBulletObject = 0;
               }
               _loc10_ = _loc2_[nextBulletObject];
               _loc3_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc10_.spriteResourceId);
            }
            if(_loc3_)
            {
               _loc1_.spriteView.spriteResource = _loc3_;
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,_loc3_.collisionShape ? _loc3_.collisionShape : CollisionShape.createRectangle(0,0,_loc3_.frameWidth,_loc3_.frameHeight));
               _loc11_ = _loc3_.frameWidth;
               _loc12_ = _loc3_.frameHeight;
               var _loc14_:int = int(nextBulletObject + 1);
               nextBulletObject = _loc14_;
            }
            else
            {
               _loc1_.spriteView.graphics.beginFill(16777215);
               _loc1_.spriteView.graphics.drawCircle(0,0,4);
               _loc1_.spriteView.graphics.endFill();
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,CollisionShape.createCircle(0,0,4));
               _loc11_ = 8;
               _loc12_ = 8;
            }
            _loc4_ = new BehaviorView(_loc1_,sceneManager);
            _loc5_ = new BulletBehavior(_loc1_,sceneManager);
            _loc4_.behavior = _loc5_;
            _loc6_ = Point.polar(Number(propertyValues.speed),(instanceView.rotation + instanceView.facingDirection) / 180 * Math.PI);
            _loc5_.velocityX = _loc6_.x;
            _loc5_.velocityY = _loc6_.y;
            _loc5_.shooter = instanceView;
            _loc1_.addBehaviorViewAt(_loc4_,0);
            _loc7_ = new Matrix();
            _loc7_.translate(Number(propertyValues.offsetX) * instanceView.spriteView.spriteResource.frameWidth,Number(propertyValues.offsetY) * instanceView.spriteView.spriteResource.frameHeight);
            _loc7_.rotate((instanceView.rotation + instanceView.facingDirection) / 180 * Math.PI);
            _loc8_ = _loc7_.transformPoint(new Point(0,0));
            if(instanceView.spriteView.scaleX < 0)
            {
               _loc8_.y *= -1;
            }
            _loc9_ = Number(propertyValues.bulletScale);
            if(!_loc9_ || isNaN(_loc9_))
            {
               _loc9_ = 1;
            }
            _loc1_.physicsObject.solid = false;
            _loc1_.x = instanceView.x + _loc8_.x;
            _loc1_.y = instanceView.y + _loc8_.y;
            _loc1_.rotation = instanceView.rotation;
            _loc1_.scaleX = instanceView.scaleX * _loc9_;
            _loc1_.scaleY = instanceView.scaleY * _loc9_;
            _loc1_.spriteView.scaleX = instanceView.spriteView.scaleX;
            _loc1_.layerId = instanceView.layerId;
            sceneManager.addInstanceView(_loc1_);
            _loc1_.depth = -Number.MAX_VALUE;
            playSound("sound",false);
            playAnimation();
         }
      }
      
      override protected function handlePrimaryActionGesture() : void
      {
         super.handlePrimaryActionGesture();
         if(propertyValues.useAltKey.toString().toLowerCase() == "true")
         {
            handleSecondaryActionGesture();
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc3_:int = int(ticksSinceLastShot + 1);
         ticksSinceLastShot = _loc3_;
      }
   }
}

