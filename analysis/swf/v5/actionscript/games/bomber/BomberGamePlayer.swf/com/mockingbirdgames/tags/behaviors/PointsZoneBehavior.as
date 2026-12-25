package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class PointsZoneBehavior extends LogicBehavior
   {
      
      private var playerInZone:Boolean = false;
      
      private var nextLookLikeObject:int = 0;
      
      private var ticksSinceReward:int = 0;
      
      public function PointsZoneBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.solid = false;
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc8_:InstanceView = null;
         var _loc9_:Point = null;
         var _loc10_:Number = NaN;
         var _loc11_:Boolean = false;
         var _loc12_:ObjectResource = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:ObjectResource = null;
         var _loc16_:SpriteResource = null;
         var _loc18_:int = int(ticksSinceReward + 1);
         ticksSinceReward = _loc18_;
         var _loc2_:Number = Number(propertyValues.threshold);
         var _loc3_:Number = Math.min(instanceView.spriteView.spriteResource.frameWidth,instanceView.spriteView.spriteResource.frameHeight) * _loc2_;
         var _loc4_:Array = getObjectPickerArrayResources("triggerProps");
         var _loc5_:Point = new Point(instanceView.x,instanceView.y);
         var _loc6_:InstanceView = null;
         var _loc7_:Number = Number.MAX_VALUE;
         for each(_loc8_ in sceneManager.instanceViews)
         {
            if(_loc8_ != instanceView)
            {
               if(_loc4_.length > 0)
               {
                  _loc11_ = false;
                  for each(_loc12_ in _loc4_)
                  {
                     if(_loc8_.objectResource == _loc12_)
                     {
                        _loc11_ = true;
                     }
                  }
                  if(!_loc11_)
                  {
                     continue;
                  }
               }
               else if(!_loc8_.playerFocus)
               {
                  continue;
               }
               _loc9_ = new Point(_loc8_.x,_loc8_.y);
               _loc10_ = Point.distance(_loc9_,_loc5_);
               if(_loc10_ < _loc3_ && _loc10_ < _loc7_)
               {
                  _loc6_ = _loc8_;
                  _loc7_ = _loc10_;
               }
            }
         }
         if(_loc6_ == null)
         {
            playerInZone = false;
         }
         else
         {
            _loc13_ = 10;
            if(!playerInZone && ticksSinceReward > _loc13_)
            {
               ticksSinceReward = 0;
               playerInZone = true;
               sceneManager.rewardPoints(instanceView);
               playSound("sound",false);
               _loc14_ = getObjectPickerArrayResources("objects");
               if(_loc14_.length > 0)
               {
                  if(nextLookLikeObject >= _loc14_.length)
                  {
                     nextLookLikeObject = -1;
                  }
                  if(nextLookLikeObject == -1)
                  {
                     _loc15_ = instanceView.objectResource;
                  }
                  else
                  {
                     _loc15_ = _loc14_[nextLookLikeObject];
                  }
                  _loc18_ = int(nextLookLikeObject + 1);
                  nextLookLikeObject = _loc18_;
                  if(_loc15_)
                  {
                     _loc16_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc15_.spriteResourceId);
                     instanceView.spriteView.spriteResource = _loc16_;
                  }
               }
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.physicsObject.solid = true;
      }
   }
}

