package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.system.ApplicationDomain;
   
   public class BehaviorFactory
   {
      
      private static var _instance:BehaviorFactory;
      
      private static const TYPE_NATIVE:String = "native";
      
      private var registry:Object = {};
      
      public function BehaviorFactory()
      {
         super();
         if(_instance)
         {
            throw new Error("BehaviorFactory is a singleton and has already been constructed.");
         }
         registerBehaviorClass("MoveForwardBackwardBehavior",MoveForwardBackwardBehavior);
         registerBehaviorClass("MoveLeftRightBehavior",MoveLeftRightBehavior);
         registerBehaviorClass("MoveUpDownBehavior",MoveUpDownBehavior);
         registerBehaviorClass("RotateLeftRightBehavior",RotateLeftRightBehavior);
         registerBehaviorClass("ShootBulletsBehavior",ShootBulletsBehavior);
         registerBehaviorClass("JumpBehavior",JumpBehavior);
         registerBehaviorClass("BlowBehavior",BlowBehavior);
         registerBehaviorClass("ThrowBehavior",ThrowBehavior);
         registerBehaviorClass("DropBehavior",DropBehavior);
         registerBehaviorClass("SpawnBehavior",SpawnBehavior);
         registerBehaviorClass("RollingBehavior",RollingBehavior);
         registerBehaviorClass("CrushBehavior",CrushBehavior);
         registerBehaviorClass("StationaryBehavior",StationaryBehavior);
         registerBehaviorClass("TumbleBehavior",TumbleBehavior);
         registerBehaviorClass("BackgroundBehavior",BackgroundBehavior);
         registerBehaviorClass("ForegroundBehavior",ForegroundBehavior);
         registerBehaviorClass("CollectableBehavior",CollectableBehavior);
         registerBehaviorClass("BounceOnContactBehavior",BounceOnContactBehavior);
         registerBehaviorClass("HurtOnContactBehavior",HurtOnContactBehavior);
         registerBehaviorClass("ElevatorBehavior",ElevatorBehavior);
         registerBehaviorClass("RandomMovementBehavior",RandomMovementBehavior);
         registerBehaviorClass("PointsZoneBehavior",PointsZoneBehavior);
         registerBehaviorClass("RegenerateBehavior",RegenerateBehavior);
         registerBehaviorClass("RicochetBehavior",RicochetBehavior);
         registerBehaviorClass("PhoenixBehavior",PhoenixBehavior);
         registerBehaviorClass("CrushableHazardBehavior",CrushableHazardBehavior);
         registerBehaviorClass("ShootAtPlayerBehavior",ShootAtPlayerBehavior);
         registerBehaviorClass("RadarBehavior",RadarBehavior);
         registerBehaviorClass("RandomDropBehavior",RandomDropBehavior);
         registerBehaviorClass("RandomSpawnBehavior",RandomSpawnBehavior);
         registerBehaviorClass("RandomCloakingBehavior",RandomCloakingBehavior);
         registerBehaviorClass("SpecialEffectsBehavior",SpecialEffectsBehavior);
         registerBehaviorClass("GlowBehavior",GlowBehavior);
         registerBehaviorClass("DecorateOnCollectBehavior",DecorateOnCollectBehavior);
         registerBehaviorClass("DecorateBehavior",DecorateBehavior);
         registerBehaviorClass("OrientOnMoveBehavior",OrientOnMoveBehavior);
         registerBehaviorClass("InvincibleBehavior",InvincibleBehavior);
         registerBehaviorClass("HealthBehavior",HealthBehavior);
         registerBehaviorClass("GravityBehavior",GravityBehavior);
         registerBehaviorClass("PointsBehavior",PointsBehavior);
         registerBehaviorClass("GhostBehavior",GhostBehavior);
      }
      
      public static function get instance() : BehaviorFactory
      {
         if(!_instance)
         {
            _instance = new BehaviorFactory();
         }
         return _instance;
      }
      
      public function registerBehaviorClass(param1:String, param2:Class) : void
      {
         trace("Registering behavior class: ",param1,param2);
         registry[param1] = param2;
      }
      
      public function createBehavior(param1:XML, param2:InstanceView, param3:SceneManager) : Behavior
      {
         var _loc4_:Class = null;
         var _loc5_:Behavior = null;
         var _loc6_:Object = null;
         if(param1.@type == TYPE_NATIVE)
         {
            if(registry[param1])
            {
               _loc4_ = registry[param1];
               return new _loc4_(param2,param3);
            }
            if(ApplicationDomain.currentDomain.hasDefinition("com.mockingbirdgames.tags.behaviors." + param1))
            {
               _loc6_ = ApplicationDomain.currentDomain.getDefinition(param1);
               trace(_loc6_);
            }
            else
            {
               trace("No registered behavior with name:",param1);
            }
         }
         else
         {
            trace("Unable to create a behavior with sourceCode:",param1.toXMLString());
         }
         return null;
      }
   }
}

