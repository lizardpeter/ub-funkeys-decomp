package com.mockingbirdgames.physics
{
   import com.mockingbirdgames.document.CollisionShape;
   
   public interface IPhysicsObject
   {
      
      function get elasticity() : Number;
      
      function set elasticity(param1:Number) : void;
      
      function set collidable(param1:Boolean) : void;
      
      function set friction(param1:Number) : void;
      
      function addMasslessForce(param1:Number, param2:Number) : void;
      
      function set angularVelocity(param1:Number) : void;
      
      function get lockRotation() : Boolean;
      
      function get gravityX() : Number;
      
      function get gravityY() : Number;
      
      function get collisionShape() : CollisionShape;
      
      function get layer() : String;
      
      function set lockRotation(param1:Boolean) : void;
      
      function set scale(param1:Number) : void;
      
      function set gravityY(param1:Number) : void;
      
      function get scale() : Number;
      
      function set flip(param1:Boolean) : void;
      
      function get id() : String;
      
      function get velocityY() : Number;
      
      function set solid(param1:Boolean) : void;
      
      function set collisionShape(param1:CollisionShape) : void;
      
      function get angularVelocity() : Number;
      
      function get collidable() : Boolean;
      
      function set layer(param1:String) : void;
      
      function set gravityX(param1:Number) : void;
      
      function get collisionShapeHeight() : Number;
      
      function set fixed(param1:Boolean) : void;
      
      function get collisionShapeX() : Number;
      
      function get velocityX() : Number;
      
      function get solid() : Boolean;
      
      function addForce(param1:Number, param2:Number) : void;
      
      function get flip() : Boolean;
      
      function addTorque(param1:Number) : void;
      
      function set mass(param1:Number) : void;
      
      function set x(param1:Number) : void;
      
      function get collisionShapeY() : Number;
      
      function set y(param1:Number) : void;
      
      function get fixed() : Boolean;
      
      function set id(param1:String) : void;
      
      function get collisionShapeWidth() : Number;
      
      function get x() : Number;
      
      function get y() : Number;
      
      function get friction() : Number;
      
      function get mass() : Number;
      
      function set rotation(param1:Number) : void;
      
      function set velocityX(param1:Number) : void;
      
      function get rotation() : Number;
      
      function set velocityY(param1:Number) : void;
   }
}

