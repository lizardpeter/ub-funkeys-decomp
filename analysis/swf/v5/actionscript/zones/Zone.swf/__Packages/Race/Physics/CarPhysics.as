class Race.Physics.CarPhysics
{
   var CarAxis;
   var CarAxisAngle;
   var Displacement;
   var EngineForceVector;
   var ExternalForce;
   var FrontLPoint;
   var FrontRPoint;
   var FrontSegment;
   var HeadingVector;
   var LeftSegment;
   var MovingBackwards;
   var NewCarAxisAngle;
   var NewDisplacement;
   var NewPosition;
   var Position;
   var RearLPoint;
   var RearRPoint;
   var RearSegment;
   var ResultantForce;
   var RightSegment;
   var Slippery;
   var SurfaceInfo;
   var Velocity;
   var CarAxisMagnitude = 16;
   var BoundingVectorsMagnitude = 35;
   var BoundingVectorsAngleDif = 0.436;
   var EngineForce = 0;
   var engineForceAcc = 0.035;
   var maxEngineForce = 0.85;
   var reverseEngineForce = -0.4;
   var ReturnTurnSpeed = 0.035;
   var turnSpeed = 0.03;
   var maxTurnAngle = 0.11;
   var turnAngle = 0;
   function CarPhysics()
   {
   }
   function Initialize(initialPosition, initialAngle)
   {
      this.Velocity = new Race.Physics.Base.Vector(0,0);
      this.Position = initialPosition;
      this.CarAxis = Race.Physics.Base.Vector.CreateVector(initialAngle,this.CarAxisMagnitude);
      this.NewCarAxisAngle = this.CarAxisAngle = initialAngle;
      this.ExternalForce = new Race.Physics.Base.Vector(0,0);
      this.Displacement = new Race.Physics.Base.Vector(0,0);
      this.NewDisplacement = new Race.Physics.Base.Vector(0,0);
   }
   function Accelerate()
   {
      this.EngineForce += this.engineForceAcc;
      if(this.EngineForce > this.maxEngineForce)
      {
         this.EngineForce = this.maxEngineForce;
      }
   }
   function NonAccelerate()
   {
      this.EngineForce = 0;
   }
   function Backwards()
   {
      this.EngineForce = this.reverseEngineForce;
   }
   function TurnRight()
   {
      this.turnAngle -= this.turnSpeed;
      if(this.turnAngle < - this.maxTurnAngle)
      {
         this.turnAngle = - this.maxTurnAngle;
      }
   }
   function TurnLeft()
   {
      this.turnAngle += this.turnSpeed;
      if(this.turnAngle > this.maxTurnAngle)
      {
         this.turnAngle = this.maxTurnAngle;
      }
   }
   function TurnStraight()
   {
      var _loc2_ = Math.abs(this.turnAngle);
      if(_loc2_ > 0)
      {
         if(_loc2_ < this.ReturnTurnSpeed)
         {
            this.turnAngle = 0;
         }
         else if(this.turnAngle > 0)
         {
            this.turnAngle -= this.ReturnTurnSpeed;
         }
         else if(this.turnAngle < 0)
         {
            this.turnAngle += this.ReturnTurnSpeed;
         }
      }
   }
   function Collide(originVector, destinyVector)
   {
      if(destinyVector.distance(this.NewPosition) < this.BoundingVectorsMagnitude * 2)
      {
         this.FrontLPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.FrontRPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.RearLPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         this.RearRPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         if(this.LeftSegment == null)
         {
            this.LeftSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.RearLPoint));
            this.RightSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontRPoint),this.NewPosition.plusNew(this.RearRPoint));
            this.FrontSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.FrontRPoint));
            this.RearSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.RearLPoint),this.NewPosition.plusNew(this.RearRPoint));
         }
         if(this.LeftSegment.Intersect(originVector,destinyVector))
         {
            return true;
         }
         if(this.RightSegment.Intersect(originVector,destinyVector))
         {
            return true;
         }
         if(this.FrontSegment.Intersect(originVector,destinyVector))
         {
            return true;
         }
         if(this.RearSegment.Intersect(originVector,destinyVector))
         {
            return true;
         }
      }
      return false;
   }
   function CalcPenetration(originVector, destinyVector)
   {
      var _loc2_;
      if(destinyVector.distance(this.NewPosition) < this.BoundingVectorsMagnitude * 2)
      {
         this.FrontLPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.FrontRPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.RearLPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         this.RearRPoint = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         if(this.LeftSegment == null)
         {
            this.LeftSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.RearLPoint));
            this.RightSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontRPoint),this.NewPosition.plusNew(this.RearRPoint));
            this.FrontSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.FrontRPoint));
            this.RearSegment = new Race.Physics.Base.Segment(this.NewPosition.plusNew(this.RearLPoint),this.NewPosition.plusNew(this.RearRPoint));
         }
         if(_loc2_ = this.LeftSegment.Penetration(originVector,destinyVector))
         {
            return _loc2_;
         }
         if(_loc2_ = this.RightSegment.Penetration(originVector,destinyVector))
         {
            return _loc2_;
         }
         if(_loc2_ = this.FrontSegment.Penetration(originVector,destinyVector))
         {
            return _loc2_;
         }
         if(_loc2_ = this.RearSegment.Penetration(originVector,destinyVector))
         {
            return _loc2_;
         }
      }
      return null;
   }
   function CalculateMovement()
   {
      this.LeftSegment = null;
      this.RightSegment = null;
      this.FrontSegment = null;
      this.RearSegment = null;
      this.ResultantForce = this.GetForceAffectedByFriction(this.GetTotalForce());
      this.CalcDisplacement();
   }
   function GetTotalForce()
   {
      var _loc2_ = new Race.Physics.Base.Vector(0,0);
      this.EngineForceVector = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle,this.EngineForce);
      _loc2_.plus(this.EngineForceVector);
      _loc2_.plus(this.Displacement);
      _loc2_.plus(this.ExternalForce);
      this.ExternalForce.x = 0;
      this.ExternalForce.y = 0;
      return _loc2_;
   }
   function GetForceAffectedByFriction(force)
   {
      this.Slippery = false;
      this.NewCarAxisAngle = this.CarAxisAngle + this.turnAngle;
      if(this.NewCarAxisAngle < 0)
      {
         this.NewCarAxisAngle += 6.283185;
      }
      if(this.NewCarAxisAngle > 6.283185)
      {
         this.NewCarAxisAngle -= 6.283185;
      }
      var _loc4_ = Race.Physics.Base.Vector.CreateVector(this.NewCarAxisAngle,1);
      var _loc5_ = _loc4_.getOrtogonal();
      var _loc3_ = force.project(_loc4_);
      var _loc2_ = force.project(_loc5_);
      if(_loc2_.magnitude() > this.SurfaceInfo.slipperyLimit)
      {
         _loc2_.mult(1 - this.SurfaceInfo.slipperyResistance);
         this.Slippery = true;
      }
      else
      {
         _loc2_.x = 0;
         _loc2_.y = 0;
      }
      _loc3_.mult(1 - this.SurfaceInfo.rollingResistance);
      return _loc3_.plusNew(_loc2_);
   }
   function CalcDisplacement()
   {
      this.MovingBackwards = this.CarAxis.dot(this.ResultantForce) < 0;
      if(this.ResultantForce.magnitude() < 0.2 && this.EngineForce == 0)
      {
         this.ResultantForce.x = 0;
         this.ResultantForce.y = 0;
         this.NewCarAxisAngle = this.CarAxisAngle;
      }
      if(this.ResultantForce.IsNull())
      {
         this.NewDisplacement.x = 0;
         this.NewDisplacement.y = 0;
      }
      else if(!this.Slippery && !this.MovingBackwards)
      {
         this.NewDisplacement.setTo(this.ResultantForce.x,this.ResultantForce.y);
         this.NewDisplacement.normalize();
         this.NewDisplacement.mult(this.ResultantForce.magnitude() - this.CarAxisMagnitude);
         this.NewDisplacement.plus(this.CarAxis);
      }
      else
      {
         this.NewDisplacement.setTo(this.ResultantForce.x,this.ResultantForce.y);
      }
      this.NewPosition = this.Position.plusNew(this.Displacement);
      this.HeadingVector = this.NewPosition.plusNew(Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle,!this.MovingBackwards ? this.BoundingVectorsMagnitude : - this.BoundingVectorsMagnitude));
   }
   function Move()
   {
      this.CarAxisAngle = this.NewCarAxisAngle;
      this.Displacement.copy(this.NewDisplacement);
      this.Position.copy(this.NewPosition);
      this.CarAxis = Race.Physics.Base.Vector.CreateVector(this.CarAxisAngle,this.CarAxisMagnitude);
   }
   function ApplyForce(v)
   {
      this.ExternalForce = v;
   }
}
