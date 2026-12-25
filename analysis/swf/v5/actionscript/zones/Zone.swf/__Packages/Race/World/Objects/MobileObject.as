class Race.World.Objects.MobileObject
{
   var DetectionMargin;
   var InitialAngle;
   var InitialPosition;
   var MobileObjController;
   var MobileObjMovieClip;
   var Physics;
   var Speed;
   var lastDepthCrd;
   var renderMovieClip;
   var targetPoint;
   var targetPoints;
   var CheckFinishLine = false;
   var CheckPointsDone = 0;
   var OutOfTrackFrames = 0;
   var PlaySounds = false;
   var IsActive = false;
   function MobileObject()
   {
   }
   function Initialize(initialPosition, initialAngle, controller, detectionMargin)
   {
      if(controller != null)
      {
         this.SetMobileObjController(controller);
      }
      if(detectionMargin != null)
      {
         this.DetectionMargin = detectionMargin;
      }
      delete this.Physics;
      this.Physics = new Race.Physics.CarPhysics();
      this.Physics.Initialize(new Race.Physics.Base.Vector(initialPosition.x,initialPosition.y),initialAngle);
      this.InitialAngle = initialAngle;
      this.InitialPosition = new Race.Physics.Base.Vector(initialPosition.x,initialPosition.y);
      this.lastDepthCrd = new Race.Physics.Base.Vector(0,0);
      this.Speed = 0;
      this.Render();
   }
   function SetMobileObjController(controller)
   {
      this.MobileObjController = controller;
      this.MobileObjController.Control(this);
   }
   function InitTargetPoints(targetPointsXML)
   {
      this.targetPoints = new Array();
      this.targetPoints = Race.Game.Points.TargetPoint.CreateTargetPoints(targetPointsXML);
      this.targetPoint = this.targetPoints[0];
      this.targetPoint.LastTarget = this.targetPoints[this.targetPoints.length - 1];
   }
   function Render()
   {
      if(!this.IsActive)
      {
         return undefined;
      }
      this.MobileObjMovieClip._x = this.Physics.Position.x;
      this.MobileObjMovieClip._y = this.Physics.Position.y;
      var _loc3_ = this.Physics.CarAxisAngle * 180 / 3.141592653589793;
      var _loc2_ = Math.round(_loc3_ / 3) + 1;
      this.MobileObjMovieClip.gotoAndStop(_loc2_);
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
   function SetMovieClip(mc, render_mc)
   {
      this.MobileObjMovieClip = mc;
      this.MobileObjMovieClip._yscale = 100;
      this.renderMovieClip = render_mc;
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
            Race.Game.SoundManager.GetInstance().PlaySound("skidding",0,1);
         }
         else
         {
            Race.Game.SoundManager.GetInstance().StopSound("skidding");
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
