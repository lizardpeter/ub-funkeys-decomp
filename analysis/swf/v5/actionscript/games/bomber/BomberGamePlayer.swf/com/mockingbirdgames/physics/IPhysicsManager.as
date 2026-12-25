package com.mockingbirdgames.physics
{
   import com.mockingbirdgames.document.CollisionShape;
   import flash.display.Sprite;
   import flash.events.IEventDispatcher;
   
   public interface IPhysicsManager extends IEventDispatcher
   {
      
      function get rightEdge() : Number;
      
      function getPhysicsObjectById(param1:String) : IPhysicsObject;
      
      function set topEdge(param1:Number) : void;
      
      function reboot() : void;
      
      function set leftEdge(param1:Number) : void;
      
      function createPhysicsObject(param1:String, param2:Number, param3:Number, param4:CollisionShape, param5:String = "") : IPhysicsObject;
      
      function get leftEdge() : Number;
      
      function destroyPhysicsObject(param1:IPhysicsObject) : void;
      
      function get bottomEdge() : Number;
      
      function set bottomEdge(param1:Number) : void;
      
      function get topEdge() : Number;
      
      function stepSimulation(param1:Number = 0.033) : void;
      
      function get debugSprite() : Sprite;
      
      function set rightEdge(param1:Number) : void;
   }
}

