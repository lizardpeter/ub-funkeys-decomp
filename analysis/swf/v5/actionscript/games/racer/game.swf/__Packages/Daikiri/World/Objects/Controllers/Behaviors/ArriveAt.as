class Daikiri.World.Objects.Controllers.Behaviors.ArriveAt extends Daikiri.World.Objects.Controllers.MobileObjController
{
   var Movil;
   var YaDoblo = false;
   var suspendControl = false;
   var turnTimes = 0;
   function ArriveAt()
   {
      super();
   }
   function Control(movil)
   {
      this.Movil = movil;
   }
   function ProcessControl()
   {
      if(this.suspendControl)
      {
         if(this.turnTimes >= 0)
         {
            if(this.turnTimes > 8)
            {
               this.turnTimes = -1;
            }
            else
            {
               this.Movil.TurnLeft();
               this.turnTimes = this.turnTimes + 1;
            }
         }
         else if(this.turnTimes < -8)
         {
            this.turnTimes = 1;
         }
         else
         {
            this.Movil.TurnRight();
            this.turnTimes = this.turnTimes - 1;
         }
         return undefined;
      }
      var _loc10_ = this.Movil.ToTargetPoint;
      var _loc13_ = _loc10_.magnitude();
      var _loc4_ = Math.round(_loc13_ / this.Movil.Speed);
      var _loc3_ = this.Movil.Speed;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = _loc3_ * 0.987 - 0.4;
         if(_loc3_ <= 0)
         {
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc6_ = _loc10_.getAngle(this.Movil.Physics.CarAxis);
      var _loc12_ = Math.abs(this.Movil.Physics.turnAngle) != this.Movil.Physics.maxTurnAngle ? this.Movil.Physics.turnAngle - this.Movil.Physics.turnSpeed : this.Movil.Physics.turnAngle;
      var _loc14_ = Math.abs(this.Movil.Physics.turnAngle) != this.Movil.Physics.maxTurnAngle ? this.Movil.Physics.turnAngle + this.Movil.Physics.turnSpeed : this.Movil.Physics.turnAngle;
      var _loc5_ = this.Movil.Physics.turnAngle;
      var _loc7_ = Math.abs(this.Movil.Physics.turnAngle);
      if(_loc7_ > 0)
      {
         if(_loc7_ < this.Movil.Physics.ReturnTurnSpeed)
         {
            _loc5_ = 0;
         }
         else if(this.Movil.Physics.turnAngle > 0)
         {
            _loc5_ = this.Movil.Physics.turnAngle - this.Movil.Physics.ReturnTurnSpeed;
         }
         else if(this.Movil.Physics.turnAngle < 0)
         {
            _loc5_ = this.Movil.Physics.turnAngle + this.Movil.Physics.ReturnTurnSpeed;
         }
      }
      var _loc8_ = Math.abs(_loc6_ - _loc5_);
      var _loc11_ = Math.abs(_loc6_ - _loc14_);
      var _loc9_ = Math.abs(_loc6_ - _loc12_);
      if(_loc11_ < _loc9_ && _loc11_ < _loc8_)
      {
         this.Movil.TurnLeft();
      }
      else if(_loc9_ < _loc8_)
      {
         this.Movil.TurnRight();
      }
      else
      {
         this.Movil.TurnStraight();
      }
      if(_loc3_ < this.Movil.TargetSpeed || this.Movil.Physics.Displacement.IsNull())
      {
         this.Movil.Accelerate();
      }
      else
      {
         this.Movil.Backwards();
      }
   }
}
