package com.mockingbirdgames.events
{
   import com.mockingbirdgames.physics.IPhysicsObject;
   import flash.events.Event;
   
   public class CollisionEvent extends Event
   {
      
      public static const COLLISION:String = "collision";
      
      public var objectA:IPhysicsObject;
      
      public var objectB:IPhysicsObject;
      
      public var xCorrection:Number;
      
      public var yCorrection:Number;
      
      public function CollisionEvent(param1:String, param2:IPhysicsObject, param3:IPhysicsObject, param4:Number, param5:Number)
      {
         super(param1);
         this.objectA = param2;
         this.objectB = param3;
         this.xCorrection = param4;
         this.yCorrection = param5;
      }
      
      override public function clone() : Event
      {
         return new CollisionEvent(type,objectA,objectB,xCorrection,yCorrection);
      }
      
      override public function toString() : String
      {
         return formatToString("CollisionEvent","objectA","objectB","xCorrection","yCorrection");
      }
   }
}

