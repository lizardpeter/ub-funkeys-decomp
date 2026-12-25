package com.mockingbirdgames.physics
{
   import Box2D.Collision.Shapes.b2BoxDef;
   import Box2D.Collision.b2AABB;
   import Box2D.Collision.b2Manifold;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.Contacts.b2Contact;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2World;
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.events.CollisionEvent;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   
   public class BoxPhysicsManager extends EventDispatcher implements IPhysicsManager
   {
      
      private static const HALF_EDGE_THICKNESS:Number = 50;
      
      private var _rightEdge:Number;
      
      internal var world:b2World;
      
      private var leftEdgeBody:b2Body;
      
      private var _bottomEdge:Number;
      
      private var rightEdgeBody:b2Body;
      
      private var _debugSprite:Sprite = new Sprite();
      
      private var layers:Array = [];
      
      private var _leftEdge:Number;
      
      private var bottomEdgeBody:b2Body;
      
      private var physicsObjects:Array = [];
      
      private var _topEdge:Number;
      
      private var topEdgeBody:b2Body;
      
      public function BoxPhysicsManager()
      {
         super();
         reboot();
      }
      
      public function set rightEdge(param1:Number) : void
      {
         if(param1 != _rightEdge)
         {
            _rightEdge = param1;
            generateEdgeBodies();
         }
      }
      
      public function get bottomEdge() : Number
      {
         return _bottomEdge;
      }
      
      public function destroyPhysicsObject(param1:IPhysicsObject) : void
      {
         if(param1 is BoxPhysicsObject)
         {
            BoxPhysicsObject(param1).dispose();
            physicsObjects.splice(physicsObjects.indexOf(param1),1);
         }
      }
      
      public function set bottomEdge(param1:Number) : void
      {
         if(param1 != _bottomEdge)
         {
            _bottomEdge = param1;
            generateEdgeBodies();
         }
      }
      
      public function set topEdge(param1:Number) : void
      {
         if(param1 != _topEdge)
         {
            _topEdge = param1;
            generateEdgeBodies();
         }
      }
      
      private function createEdgeBody(param1:Number, param2:Number, param3:Number, param4:Number) : b2Body
      {
         var _loc5_:b2BoxDef = new b2BoxDef();
         var _loc6_:b2BodyDef = new b2BodyDef();
         _loc6_.AddShape(_loc5_);
         _loc5_.extents.Set(param3 / 2,param4 / 2);
         _loc6_.position.Set(param1,param2);
         _loc5_.categoryBits = 2;
         _loc5_.groupIndex = 1;
         return world.CreateBody(_loc6_);
      }
      
      public function getPhysicsObjectById(param1:String) : IPhysicsObject
      {
         var _loc2_:IPhysicsObject = null;
         for each(_loc2_ in physicsObjects)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function reboot() : void
      {
         var _loc1_:BoxPhysicsObject = null;
         for each(_loc1_ in physicsObjects)
         {
            _loc1_.dispose();
         }
         layers = [];
         leftEdgeBody = null;
         rightEdgeBody = null;
         topEdgeBody = null;
         bottomEdgeBody = null;
         if(world)
         {
            world.CleanBodyList();
         }
         world = null;
         debugSprite.graphics.clear();
         while(debugSprite.numChildren)
         {
            debugSprite.removeChildAt(0);
         }
         var _loc2_:b2AABB = new b2AABB();
         _loc2_.minVertex.Set(-256,-256);
         _loc2_.maxVertex.Set(10240,10240);
         world = new b2World(_loc2_,new b2Vec2(),true);
         generateEdgeBodies();
      }
      
      private function generateEdgeBodies() : void
      {
         if(leftEdgeBody)
         {
            world.DestroyBody(leftEdgeBody);
         }
         leftEdgeBody = createEdgeBody(leftEdge - HALF_EDGE_THICKNESS,(bottomEdge - topEdge) / 2 + topEdge,HALF_EDGE_THICKNESS * 2,bottomEdge - topEdge);
         if(rightEdgeBody)
         {
            world.DestroyBody(rightEdgeBody);
         }
         rightEdgeBody = createEdgeBody(rightEdge + HALF_EDGE_THICKNESS,(bottomEdge - topEdge) / 2 + topEdge,HALF_EDGE_THICKNESS * 2,bottomEdge - topEdge);
         if(topEdgeBody)
         {
            world.DestroyBody(topEdgeBody);
         }
         topEdgeBody = createEdgeBody((rightEdge - leftEdge) / 2 + leftEdge,topEdge - HALF_EDGE_THICKNESS,rightEdge - leftEdge + HALF_EDGE_THICKNESS * 2,HALF_EDGE_THICKNESS * 2);
         if(bottomEdgeBody)
         {
            world.DestroyBody(bottomEdgeBody);
         }
         bottomEdgeBody = createEdgeBody((rightEdge - leftEdge) / 2 + leftEdge,bottomEdge + HALF_EDGE_THICKNESS,rightEdge - leftEdge + HALF_EDGE_THICKNESS * 2,HALF_EDGE_THICKNESS * 2);
      }
      
      public function get topEdge() : Number
      {
         return _topEdge;
      }
      
      public function set leftEdge(param1:Number) : void
      {
         if(param1 != _leftEdge)
         {
            _leftEdge = param1;
            generateEdgeBodies();
         }
      }
      
      public function createPhysicsObject(param1:String, param2:Number, param3:Number, param4:CollisionShape, param5:String = "") : IPhysicsObject
      {
         var _loc6_:BoxPhysicsObject = new BoxPhysicsObject(this,param2,param3,param4);
         _loc6_.id = param1;
         physicsObjects.push(_loc6_);
         _loc6_.layer = param5;
         return _loc6_;
      }
      
      public function get debugSprite() : Sprite
      {
         return _debugSprite;
      }
      
      public function get rightEdge() : Number
      {
         return _rightEdge;
      }
      
      public function stepSimulation(param1:Number = 0.033) : void
      {
         var _loc2_:IPhysicsObject = null;
         var _loc3_:int = 0;
         var _loc4_:b2Contact = null;
         var _loc5_:IPhysicsObject = null;
         var _loc6_:IPhysicsObject = null;
         var _loc7_:b2Vec2 = null;
         for each(_loc2_ in physicsObjects)
         {
            if(_loc2_.gravityX != 0 || _loc2_.gravityY != 0)
            {
               _loc2_.addMasslessForce(_loc2_.gravityX,_loc2_.gravityY);
               _loc2_.velocityX *= 0.8;
            }
            else
            {
               _loc2_.velocityX *= 0.8;
               _loc2_.velocityY *= 0.8;
            }
         }
         _loc3_ = 10;
         world.Step(param1,_loc3_);
         _loc4_ = world.GetContactList();
         while(_loc4_)
         {
            _loc5_ = _loc4_.GetShape1().GetBody().GetUserData() as IPhysicsObject;
            _loc6_ = _loc4_.GetShape2().GetBody().GetUserData() as IPhysicsObject;
            if(_loc4_.GetManifoldCount() > 0)
            {
               _loc7_ = b2Manifold(_loc4_.GetManifolds()[0]).normal;
            }
            else
            {
               _loc7_ = new b2Vec2();
            }
            if(Boolean(_loc5_) || Boolean(_loc6_))
            {
               dispatchEvent(new CollisionEvent(CollisionEvent.COLLISION,_loc5_,_loc6_,_loc7_.x,_loc7_.y));
            }
            _loc4_ = _loc4_.GetNext();
         }
      }
      
      public function get leftEdge() : Number
      {
         return _leftEdge;
      }
      
      internal function getLayerByName(param1:String) : int
      {
         var _loc2_:int = layers.indexOf(param1);
         if(_loc2_ != -1)
         {
            return _loc2_;
         }
         return layers.push(param1) - 1;
      }
   }
}

