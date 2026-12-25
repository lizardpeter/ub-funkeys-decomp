class Daikiri.World.Objects.MobileObject
{
   var DetectionMargin;
   var Laps;
   var MobileObjController;
   var MobileObjMovieClip;
   var Physics;
   var Speed;
   var CheckFinishLine = false;
   var CheckPointsDone = 0;
   var OutOfTrackFrames = 0;
   var PlaySounds = false;
   var staticCollide = true;
   var mobileCollide = true;
   var isContlolled = true;
   var TargetSpeed = 40;
   var DeffaultTargetSpeed = 40;
   function MobileObject()
   {
   }
   function Initialize(initialPosition, initialAngle, controller, detectionMargin)
   {
      this.SetMobileObjController(controller);
      this.DetectionMargin = detectionMargin;
      this.Physics = new Daikiri.Physics.CarPhysics();
      this.Physics.Initialize(initialPosition,initialAngle);
      this.Speed = 0;
      this.Laps = new Daikiri.Game.Lap.Laps();
   }
   function SetMobileObjController(controller)
   {
      this.MobileObjController = controller;
      this.MobileObjController.Control(this);
   }
   function Render()
   {
      this.MobileObjMovieClip._x = this.Physics.Position.x;
      this.MobileObjMovieClip._y = this.Physics.Position.y;
      var _loc3_ = this.Physics.CarAxisAngle * 180 / 3.141592653589793;
      var _loc2_ = 61 - Math.round(_loc3_ / 6);
      this.MobileObjMovieClip.gotoAndStop(_loc2_);
      this.MobileObjMovieClip.Carroceria.gotoAndStop(_loc2_);
   }
   function Accelerate()
   {
      this.Physics.Accelerate();
      this.MobileObjMovieClip.Freno._visible = false;
   }
   function NonAccelerate()
   {
      this.Physics.NonAccelerate();
      this.MobileObjMovieClip.Freno._visible = false;
   }
   function Backwards()
   {
      this.Physics.Backwards();
      this.MobileObjMovieClip.Freno._visible = true;
   }
   function TurnRight()
   {
      this.Physics.TurnRight();
   }
   function TurnLeft()
   {
      this.Physics.TurnLeft();
   }
   function TurnStraight()
   {
      this.Physics.TurnStraight();
   }
   function SetMovieClip(mc)
   {
      this.MobileObjMovieClip = mc;
      this.MobileObjMovieClip.Carroceria.swapDepths(200);
      this.MobileObjMovieClip._yscale = 100;
      this.MobileObjMovieClip.Freno._visible = false;
      this.MobileObjMovieClip.MarchaA._visible = false;
   }
   function SetColor(ra, rb, ga, gb, ba, bb, aa, ab)
   {
      var _loc2_ = new Object();
      _loc2_.ra = ra;
      _loc2_.rb = rb;
      _loc2_.ga = ga;
      _loc2_.gb = gb;
      _loc2_.ba = ba;
      _loc2_.bb = bb;
      _loc2_.aa = aa;
      _loc2_.ab = ab;
      var _loc3_ = new Color(this.MobileObjMovieClip.Carroceria);
      _loc3_.setTransform(_loc2_);
   }
   function Move()
   {
      this.Physics.Move();
      if(this.PlaySounds)
      {
         if(this.Physics.Slippery)
         {
            Daikiri.Game.SoundManager.GetInstance().PlaySound("skidding",0,1);
         }
         else
         {
            Daikiri.Game.SoundManager.GetInstance().StopSound("skidding");
         }
      }
      this.Speed = this.Physics.Displacement.magnitude();
   }
   function CalculateMovement()
   {
      this.Physics.CalculateMovement();
   }
   function set SurfaceInfo(sInfo)
   {
      this.Physics.SurfaceInfo = sInfo;
   }
   function get SurfaceInfo()
   {
      return this.Physics.SurfaceInfo;
   }
}
