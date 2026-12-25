package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class SpawnBehavior extends GestureBehavior
   {
      
      private var ticksSinceLastSpawn:int = 0;
      
      private var nextSpawnedObject:int = 0;
      
      public function SpawnBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handlePrimaryActionGesture() : void
      {
         var _loc1_:Array = null;
         var _loc2_:ObjectResource = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc6_:InstanceView = null;
         var _loc7_:Number = NaN;
         if(ticksSinceLastSpawn > Number(propertyValues.delay))
         {
            ticksSinceLastSpawn = 0;
            _loc1_ = getObjectPickerArrayResources("objects");
            if(_loc1_.length == 0)
            {
               return;
            }
            if(nextSpawnedObject >= _loc1_.length)
            {
               nextSpawnedObject = 0;
            }
            _loc2_ = _loc1_[nextSpawnedObject];
            _loc3_ = Number(propertyValues.direction);
            _loc4_ = Number(propertyValues.speed) * 10;
            _loc5_ = Number(propertyValues.maxSpawns);
            _loc6_ = spawnObject(_loc2_,_loc3_,_loc4_,null,_loc5_);
            if(_loc6_)
            {
               _loc7_ = Number(propertyValues.bulletScale);
               if(!_loc7_ || isNaN(_loc7_))
               {
                  _loc7_ = 1;
               }
               _loc6_.scaleX *= _loc7_;
               _loc6_.scaleY *= _loc7_;
               var _loc9_:int = int(nextSpawnedObject + 1);
               nextSpawnedObject = _loc9_;
               playSound("sound",false);
               playAnimation();
            }
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc3_:int = int(ticksSinceLastSpawn + 1);
         ticksSinceLastSpawn = _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
   }
}

