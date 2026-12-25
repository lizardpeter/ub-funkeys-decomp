package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class RandomSpawnBehavior extends LogicBehavior
   {
      
      private var ticksSinceLastSpawn:int = 0;
      
      private var nextSpawnedObject:int = 0;
      
      private var totalSpawns:int = 0;
      
      public function RandomSpawnBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc5_:int = int(ticksSinceLastSpawn + 1);
         ticksSinceLastSpawn = _loc5_;
         var _loc2_:Number = Number(propertyValues.delay);
         var _loc3_:Number = Math.random() * _loc2_ + _loc2_;
         if(ticksSinceLastSpawn > _loc3_)
         {
            spawn();
            ticksSinceLastSpawn = 0;
         }
      }
      
      private function spawn() : void
      {
         var _loc10_:Number = NaN;
         var _loc1_:Number = Number(propertyValues.maxLifetimeSpawns);
         if(totalSpawns >= _loc1_)
         {
            return;
         }
         var _loc2_:Number = Number(propertyValues.playerRange);
         var _loc3_:InstanceView = findClosestPlayer();
         if(!_loc3_ || distanceToInstance(_loc3_) > _loc2_)
         {
            return;
         }
         var _loc4_:Array = getObjectPickerArrayResources("objects");
         if(_loc4_.length == 0)
         {
            return;
         }
         if(nextSpawnedObject >= _loc4_.length)
         {
            nextSpawnedObject = 0;
         }
         var _loc5_:ObjectResource = _loc4_[nextSpawnedObject];
         var _loc6_:Number = Number(propertyValues.direction);
         var _loc7_:Number = Number(propertyValues.speed) * 10;
         var _loc8_:int = Number(propertyValues.maxSpawns);
         var _loc9_:InstanceView = spawnObject(_loc5_,_loc6_,_loc7_,null,_loc8_);
         if(_loc9_)
         {
            _loc10_ = Number(propertyValues.bulletScale);
            if(!_loc10_ || isNaN(_loc10_))
            {
               _loc10_ = 1;
            }
            _loc9_.scaleX *= _loc10_;
            _loc9_.scaleY *= _loc10_;
            var _loc12_:int = int(nextSpawnedObject + 1);
            nextSpawnedObject = _loc12_;
            _loc12_ = int(totalSpawns + 1);
            totalSpawns = _loc12_;
            playSound("sound",false);
            playAnimation();
         }
      }
   }
}

