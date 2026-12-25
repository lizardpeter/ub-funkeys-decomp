class Daikiri.Physics.CarPhysics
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
   var HeadingVectorL;
   var HeadingVectorR;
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
   var arrXCoords;
   var arrYCoords;
   var CarAxisMagnitude = 16;
   var BoundingVectorsMagnitude = 42;
   var BoundingVectorsAngleDif = 0.37;
   var EngineForce = 0;
   var engineForceAcc = 0.035;
   var maxEngineForce = 0.85;
   var reverseEngineForce = -0.4;
   var ReturnTurnSpeed = 0.03;
   var turnSpeed = 0.015;
   var maxTurnAngle = 0.11;
   var turnAngle = 0;
   var affectResistance = true;
   var allowMove = true;
   function CarPhysics()
   {
   }
   function Initialize(initialPosition, initialAngle)
   {
      this.Velocity = new Daikiri.Physics.Base.Vector(0,0);
      this.Position = initialPosition;
      this.CarAxis = Daikiri.Physics.Base.Vector.CreateVector(initialAngle,this.CarAxisMagnitude);
      this.NewCarAxisAngle = this.CarAxisAngle = initialAngle;
      this.ExternalForce = new Daikiri.Physics.Base.Vector(0,0);
      this.Displacement = new Daikiri.Physics.Base.Vector(0,0);
      this.NewDisplacement = new Daikiri.Physics.Base.Vector(0,0);
      this.arrXCoords = new Array();
      this.arrYCoords = new Array();
      var _loc2_ = 0;
      while(_loc2_ <= 150)
      {
         this.arrXCoords[_loc2_] = -100;
         this.arrYCoords[_loc2_] = -100;
         _loc2_ = _loc2_ + 1;
      }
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
   function CalcPenetration(originVector, destinyVector)
   {
      var _loc2_;
      if(destinyVector.distance(this.NewPosition) < this.BoundingVectorsMagnitude * 2)
      {
         this.FrontLPoint = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.FrontRPoint = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,this.BoundingVectorsMagnitude);
         this.RearLPoint = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         this.RearRPoint = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,- this.BoundingVectorsMagnitude);
         this.FrontLPoint.y *= 0.4;
         this.FrontRPoint.y *= 0.4;
         this.RearLPoint.y *= 0.4;
         this.RearRPoint.y *= 0.4;
         if(this.LeftSegment == null)
         {
            this.LeftSegment = new Daikiri.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.RearLPoint));
            this.RightSegment = new Daikiri.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontRPoint),this.NewPosition.plusNew(this.RearRPoint));
            this.FrontSegment = new Daikiri.Physics.Base.Segment(this.NewPosition.plusNew(this.FrontLPoint),this.NewPosition.plusNew(this.FrontRPoint));
            this.RearSegment = new Daikiri.Physics.Base.Segment(this.NewPosition.plusNew(this.RearLPoint),this.NewPosition.plusNew(this.RearRPoint));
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
      var _loc2_ = new Daikiri.Physics.Base.Vector(0,0);
      this.EngineForceVector = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle,this.EngineForce);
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
      var _loc4_ = Daikiri.Physics.Base.Vector.CreateVector(this.NewCarAxisAngle,1);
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
      if(this.affectResistance)
      {
         _loc3_.mult(1 - this.SurfaceInfo.rollingResistance);
      }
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
      this.Displacement.y *= 0.6;
      this.NewPosition = this.Position.plusNew(this.Displacement);
      this.HeadingVector = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle,!this.MovingBackwards ? this.BoundingVectorsMagnitude : - this.BoundingVectorsMagnitude);
      this.HeadingVector.y *= 0.6;
      this.HeadingVector.plus(this.NewPosition);
      this.HeadingVectorL = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle - this.BoundingVectorsAngleDif,!this.MovingBackwards ? this.BoundingVectorsMagnitude : - this.BoundingVectorsMagnitude);
      this.HeadingVectorR = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle + this.BoundingVectorsAngleDif,!this.MovingBackwards ? this.BoundingVectorsMagnitude : - this.BoundingVectorsMagnitude);
      this.HeadingVectorL.y *= 0.6;
      this.HeadingVectorL.plus(this.NewPosition);
      this.HeadingVectorR.y *= 0.6;
      this.HeadingVectorR.plus(this.NewPosition);
   }
   function Move()
   {
      if(!this.allowMove)
      {
         return undefined;
      }
      this.CarAxisAngle = this.NewCarAxisAngle;
      this.Displacement.copy(this.NewDisplacement);
      this.Position.copy(this.NewPosition);
      this.CarAxis = Daikiri.Physics.Base.Vector.CreateVector(this.CarAxisAngle,this.CarAxisMagnitude);
   }
   function ApplyForce(v)
   {
      this.ExternalForce = v;
   }
}
