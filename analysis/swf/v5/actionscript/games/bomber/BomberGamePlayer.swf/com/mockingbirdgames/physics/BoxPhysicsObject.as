package com.mockingbirdgames.physics
{
   import Box2D.Collision.Shapes.b2BoxDef;
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2PolyDef;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.utils.MathUtils;
   
   public class BoxPhysicsObject implements IPhysicsObject
   {
      
      private static const NON_COLLIDABLE_GROUP_INDEX:int = 1;
      
      private static const FIRST_COLLIDABLE_GROUP_INDEX:int = 2;
      
      private var _scale:Number = 1;
      
      private var _flip:Boolean = false;
      
      private var _layer:String;
      
      internal var gravity:b2Vec2 = new b2Vec2(0,0);
      
      private var _friction:Number = 0.2;
      
      private var _elasticity:Number = 0;
      
      private var _fixed:Boolean = false;
      
      private var _collidable:Boolean = true;
      
      internal var body:b2Body;
      
      private var _lockRotation:Boolean = true;
      
      private var _solid:Boolean = true;
      
      private var manager:BoxPhysicsManager;
      
      private var _collisionShape:CollisionShape;
      
      private var _id:String;
      
      private var _mass:Number = 1;
      
      public function BoxPhysicsObject(param1:BoxPhysicsManager, param2:Number = 0, param3:Number = 0, param4:CollisionShape = null)
      {
         super();
         this.manager = param1;
         rebuildBody();
         this.collisionShape = param4;
         this.x = param2;
         this.y = param3;
      }
      
      public function set fixed(param1:Boolean) : void
      {
         if(param1 != _fixed)
         {
            _fixed = param1;
            rebuildBody();
         }
      }
      
      public function addTorque(param1:Number) : void
      {
         body.WakeUp();
         body.ApplyTorque(param1);
      }
      
      public function set friction(param1:Number) : void
      {
         if(param1 != _friction)
         {
            _friction = param1;
            rebuildBody();
         }
      }
      
      public function get velocityY() : Number
      {
         return body.GetLinearVelocity().y;
      }
      
      public function set collisionShape(param1:CollisionShape) : void
      {
         if(param1 != _collisionShape)
         {
            _collisionShape = param1;
            rebuildBody();
         }
      }
      
      internal function dispose() : void
      {
         if(body)
         {
            manager.world.DestroyBody(body);
         }
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      public function get velocityX() : Number
      {
         return body.GetLinearVelocity().x;
      }
      
      public function set velocityX(param1:Number) : void
      {
         body.SetLinearVelocity(new b2Vec2(param1,velocityY));
         body.WakeUp();
      }
      
      public function set velocityY(param1:Number) : void
      {
         body.SetLinearVelocity(new b2Vec2(velocityX,param1));
         body.WakeUp();
      }
      
      public function get scale() : Number
      {
         return _scale;
      }
      
      public function set id(param1:String) : void
      {
         _id = param1;
      }
      
      public function get layer() : String
      {
         return _layer;
      }
      
      public function set solid(param1:Boolean) : void
      {
         if(param1 != _solid)
         {
            _solid = param1;
            rebuildBody();
         }
      }
      
      private function rebuildBody() : void
      {
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         if(body)
         {
            _loc1_ = x;
            _loc2_ = y;
            _loc3_ = velocityX;
            _loc4_ = velocityY;
            _loc5_ = rotation;
            manager.world.DestroyBody(body);
         }
         var _loc6_:b2BodyDef = buildBodyDefFromCollisionShape(collisionShape);
         _loc6_.preventRotation = lockRotation;
         _loc6_.position.Set(_loc1_,_loc2_);
         _loc6_.rotation = _loc5_ / 180 * Math.PI;
         _loc6_.linearVelocity.Set(_loc3_,_loc4_);
         body = manager.world.CreateBody(_loc6_);
         body.m_userData = this;
      }
      
      public function addMasslessForce(param1:Number, param2:Number) : void
      {
         param1 *= body.GetMass();
         param2 *= body.GetMass();
         addForce(param1,param2);
      }
      
      public function get flip() : Boolean
      {
         return _flip;
      }
      
      private function buildBodyDefFromCollisionShape(param1:CollisionShape) : b2BodyDef
      {
         var _loc3_:b2CircleDef = null;
         var _loc4_:b2BoxDef = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:b2PolyDef = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:b2Vec2 = null;
         var _loc12_:b2CircleDef = null;
         var _loc2_:b2BodyDef = new b2BodyDef();
         if(param1)
         {
            if(param1.type == CollisionShape.CIRCLE)
            {
               _loc3_ = new b2CircleDef();
               _loc3_.localPosition.x = Number(param1.coords[0]) * scale * (flip ? -1 : 1);
               _loc3_.localPosition.y = Number(param1.coords[1]) * scale;
               _loc3_.radius = Number(param1.coords[2]) * scale;
               if(fixed)
               {
                  _loc3_.density = 0;
               }
               else
               {
                  _loc3_.density = mass / (Math.PI * _loc3_.radius * _loc3_.radius);
               }
               _loc3_.friction = friction;
               _loc3_.restitution = elasticity;
               _loc3_.sensor = !solid;
               _loc3_.categoryBits = 1;
               _loc3_.maskBits = 2;
               if(!collidable)
               {
                  _loc3_.groupIndex = -NON_COLLIDABLE_GROUP_INDEX;
               }
               else
               {
                  _loc3_.groupIndex = FIRST_COLLIDABLE_GROUP_INDEX + manager.getLayerByName(layer);
               }
               _loc2_.AddShape(_loc3_);
            }
            else if(param1.type == CollisionShape.OBB)
            {
               _loc4_ = new b2BoxDef();
               _loc4_.localPosition.x = Number(param1.coords[0]) * scale * (flip ? -1 : 1);
               _loc4_.localPosition.y = Number(param1.coords[1]) * scale;
               _loc5_ = Number(param1.coords[2]) * scale;
               _loc6_ = Number(param1.coords[3]) * scale;
               _loc4_.extents.Set(_loc5_ / 2,_loc6_ / 2);
               if(fixed)
               {
                  _loc4_.density = 0;
               }
               else
               {
                  _loc4_.density = mass / (_loc5_ * _loc6_);
               }
               _loc4_.friction = friction;
               _loc4_.restitution = elasticity;
               _loc4_.sensor = !solid;
               _loc4_.categoryBits = 1;
               _loc4_.maskBits = 2;
               if(!collidable)
               {
                  _loc4_.groupIndex = -NON_COLLIDABLE_GROUP_INDEX;
               }
               else
               {
                  _loc4_.groupIndex = FIRST_COLLIDABLE_GROUP_INDEX + manager.getLayerByName(layer);
               }
               _loc2_.AddShape(_loc4_);
            }
            else if(param1.type == CollisionShape.POLY)
            {
               _loc7_ = new b2PolyDef();
               _loc8_ = MathUtils.findCentroid(param1.coords);
               _loc7_.localPosition.x = 0;
               _loc7_.localPosition.y = 0;
               _loc9_ = 0;
               while(_loc9_ < param1.coords.length)
               {
                  _loc10_ = flip ? int(param1.coords.length - 2 - _loc9_) : _loc9_;
                  _loc11_ = new b2Vec2();
                  _loc11_.x = param1.coords[_loc10_] * scale * (flip ? -1 : 1);
                  _loc11_.y = param1.coords[_loc10_ + 1] * scale;
                  _loc7_.vertices[_loc7_.vertexCount] = _loc11_;
                  ++_loc7_.vertexCount;
                  _loc9_ += 2;
               }
               if(fixed)
               {
                  _loc7_.density = 0;
               }
               else
               {
                  _loc7_.density = mass / _loc8_.area;
               }
               _loc7_.friction = friction;
               _loc7_.restitution = elasticity;
               _loc7_.sensor = !solid;
               _loc7_.categoryBits = 1;
               _loc7_.maskBits = 2;
               if(!collidable)
               {
                  _loc7_.groupIndex = -NON_COLLIDABLE_GROUP_INDEX;
               }
               else
               {
                  _loc7_.groupIndex = FIRST_COLLIDABLE_GROUP_INDEX + manager.getLayerByName(layer);
               }
               _loc2_.AddShape(_loc7_);
            }
         }
         else
         {
            _loc12_ = new b2CircleDef();
            _loc12_.radius = 1;
            if(fixed)
            {
               _loc12_.density = 0;
            }
            else
            {
               _loc12_.density = mass / Math.PI;
            }
            _loc12_.friction = friction;
            _loc12_.restitution = elasticity;
            _loc12_.sensor = !solid;
            _loc12_.categoryBits = 1;
            _loc12_.maskBits = 2;
            if(!collidable)
            {
               _loc12_.groupIndex = -NON_COLLIDABLE_GROUP_INDEX;
            }
            else
            {
               _loc12_.groupIndex = FIRST_COLLIDABLE_GROUP_INDEX + manager.getLayerByName(layer);
            }
            _loc2_.AddShape(_loc12_);
         }
         return _loc2_;
      }
      
      public function set elasticity(param1:Number) : void
      {
         if(param1 != _elasticity)
         {
            _elasticity = param1;
            rebuildBody();
         }
      }
      
      public function get fixed() : Boolean
      {
         return _fixed;
      }
      
      public function get collisionShapeWidth() : Number
      {
         if(collisionShape)
         {
            if(collisionShape.type == CollisionShape.OBB)
            {
               return collisionShape.coords[2];
            }
            return collisionShape.coords[2] * 2;
         }
         return 0;
      }
      
      public function get rotation() : Number
      {
         return body.GetRotation() / Math.PI * 180;
      }
      
      public function get x() : Number
      {
         return body.GetOriginPosition().x;
      }
      
      public function get y() : Number
      {
         return body.GetOriginPosition().y;
      }
      
      public function get collisionShape() : CollisionShape
      {
         return _collisionShape;
      }
      
      public function set lockRotation(param1:Boolean) : void
      {
         if(param1 != _lockRotation)
         {
            _lockRotation = param1;
            rebuildBody();
         }
      }
      
      public function set scale(param1:Number) : void
      {
         if(param1 != _scale)
         {
            _scale = param1;
            rebuildBody();
         }
      }
      
      public function set gravityY(param1:Number) : void
      {
         gravity.y = param1;
      }
      
      public function set gravityX(param1:Number) : void
      {
         gravity.x = param1;
      }
      
      public function set layer(param1:String) : void
      {
         if(param1 != _layer)
         {
            _layer = param1;
            rebuildBody();
         }
      }
      
      public function get collisionShapeY() : Number
      {
         if(collisionShape)
         {
            return collisionShape.coords[1];
         }
         return 0;
      }
      
      public function get solid() : Boolean
      {
         return _solid;
      }
      
      public function get collisionShapeX() : Number
      {
         if(collisionShape)
         {
            return collisionShape.coords[0];
         }
         return 0;
      }
      
      public function get elasticity() : Number
      {
         return _elasticity;
      }
      
      public function set angularVelocity(param1:Number) : void
      {
         body.SetAngularVelocity(param1);
         body.WakeUp();
      }
      
      public function set collidable(param1:Boolean) : void
      {
         if(param1 != _collidable)
         {
            _collidable = param1;
            rebuildBody();
         }
      }
      
      public function get collisionShapeHeight() : Number
      {
         if(collisionShape)
         {
            if(collisionShape.type == CollisionShape.OBB)
            {
               return collisionShape.coords[3];
            }
            return collisionShape.coords[2] * 2;
         }
         return 0;
      }
      
      public function get gravityX() : Number
      {
         return gravity.x;
      }
      
      public function get lockRotation() : Boolean
      {
         return _lockRotation;
      }
      
      public function get gravityY() : Number
      {
         return gravity.y;
      }
      
      public function addForce(param1:Number, param2:Number) : void
      {
         body.WakeUp();
         body.ApplyImpulse(new b2Vec2(param1,param2),body.GetCenterPosition());
      }
      
      public function get collidable() : Boolean
      {
         return _collidable;
      }
      
      public function get angularVelocity() : Number
      {
         return body.GetAngularVelocity();
      }
      
      public function set flip(param1:Boolean) : void
      {
         if(param1 != _flip)
         {
            _flip = param1;
            rebuildBody();
         }
      }
      
      public function set mass(param1:Number) : void
      {
         if(param1 != _mass)
         {
            _mass = param1;
            rebuildBody();
         }
      }
      
      public function set y(param1:Number) : void
      {
         body.SetOriginPosition(new b2Vec2(x,param1),rotation / 180 * Math.PI);
      }
      
      public function get mass() : Number
      {
         return _mass;
      }
      
      public function get friction() : Number
      {
         return _friction;
      }
      
      public function set rotation(param1:Number) : void
      {
         body.SetOriginPosition(new b2Vec2(x,y),param1 / 180 * Math.PI);
      }
      
      public function set x(param1:Number) : void
      {
         body.SetOriginPosition(new b2Vec2(param1,y),rotation / 180 * Math.PI);
      }
   }
}

