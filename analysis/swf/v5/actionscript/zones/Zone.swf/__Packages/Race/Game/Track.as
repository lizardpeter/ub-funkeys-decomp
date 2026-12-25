class Race.Game.Track
{
   var alertPoints;
   var semaphore;
   var startGridPoints;
   var targetPoints;
   var world;
   function Track()
   {
      this.startGridPoints = new Array();
      this.targetPoints = new Array();
      this.alertPoints = new Array();
   }
   static function CreateTrack(trackXML)
   {
      var _loc2_ = new Race.Game.Track();
      _loc2_.world = new Race.World.WorldFactory().CreateWorld(null,trackXML.firstChild.childNodes[1],trackXML.firstChild.childNodes[4],trackXML.firstChild.attributes.WorldPath);
      var _loc4_ = new Race.Physics.Base.Vector(trackXML.firstChild.childNodes[5].childNodes[0].attributes.x,trackXML.firstChild.childNodes[5].childNodes[0].attributes.y);
      var _loc3_ = new Race.Physics.Base.Vector(trackXML.firstChild.childNodes[5].childNodes[1].attributes.x,trackXML.firstChild.childNodes[5].childNodes[1].attributes.y);
      _loc2_.finishLine = new Race.Physics.Base.Segment(_loc4_,_loc3_);
      _loc2_.tilesMovieClipName = "xTilesMovieClip";
      _loc2_.miniMapPath = trackXML.firstChild.attributes.MiniMapPath;
      var _loc6_ = trackXML.firstChild.childNodes[0];
      var _loc7_ = trackXML.firstChild.childNodes[2];
      var _loc5_ = trackXML.firstChild.childNodes[3];
      _loc2_.startGridPoints = Race.Game.Points.StartGridPoint.CreateStartGridPoints(_loc6_);
      _loc2_.targetPoints = Race.Game.Points.TargetPoint.CreateTargetPoints(_loc7_);
      _loc2_.alertPoints = Race.Game.Points.AlertPoint.CreateAlertPoints(_loc5_);
      return _loc2_;
   }
   function Initialize()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         this.world.MobileObjects[_loc2_].targetPoint = this.world.MobileObjects[_loc2_].targetPoints[0];
         this.world.MobileObjects[_loc2_].targetPoint.LastTarget = this.world.MobileObjects[_loc2_].targetPoints[this.world.MobileObjects[_loc2_].targetPoints.length - 1];
         _loc2_ = _loc2_ + 1;
      }
   }
   function DetectTargetPoints()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         if(this.world.MobileObjects[_loc2_].targetPoint.Position.distance(this.world.MobileObjects[_loc2_].Physics.Position) < this.world.MobileObjects[_loc2_].DetectionMargin)
         {
            _loc3_ = this.world.MobileObjects[_loc2_].targetPoint;
            this.world.MobileObjects[_loc2_].targetPoint = this.world.MobileObjects[_loc2_].targetPoints[this.world.MobileObjects[_loc2_].targetPoint.NextId];
            this.world.MobileObjects[_loc2_].targetPoint.LastTarget = _loc3_;
            this.world.MobileObjects[_loc2_].CheckFinishLine = this.world.MobileObjects[_loc2_].targetPoint.IsFirstPoint;
            this.world.MobileObjects[_loc2_].CheckPointsDone++;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function CheckOutOfTrack()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         if(this.world.MobileObjects[_loc2_].SurfaceInfo.insideTrack)
         {
            this.world.MobileObjects[_loc2_].OutOfTrackFrames = 0;
         }
         else
         {
            this.world.MobileObjects[_loc2_].OutOfTrackFrames++;
            if(this.world.MobileObjects[_loc2_].OutOfTrackFrames > 230)
            {
               this.world.MobileObjects[_loc2_].OutOfTrackFrames = 0;
               this.world.MobileObjects[_loc2_].Physics.Position.x = this.world.MobileObjects[_loc2_].targetPoint.LastTarget.Position.x;
               this.world.MobileObjects[_loc2_].Physics.Position.y = this.world.MobileObjects[_loc2_].targetPoint.LastTarget.Position.y;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function ShowOffTrackMessage(object)
   {
      var _loc1_ = Math.round((object.OutOfTrackFrames - 50) / 40);
      _loc1_ = _loc1_ >= 0 ? _loc1_ : 0;
   }
   function AddCar(controller, gridPos, detectionMargin, engineForceAcc, maxEngineForce)
   {
      var _loc2_ = new Race.World.Objects.MobileObject();
      _loc2_.Initialize(this.startGridPoints[gridPos].Position,this.startGridPoints[gridPos].Angle,controller,detectionMargin);
      _loc2_.Physics.engineForceAcc = engineForceAcc;
      _loc2_.Physics.maxEngineForce = maxEngineForce;
      this.world.MobileObjects.push(_loc2_);
      return _loc2_;
   }
   function DetectAlertPoints(object)
   {
      if(object.AlertPoint.Position.distance(object.Physics.Position) < 400)
      {
         object.AlertPoint = this.alertPoints[object.AlertPoint.NextId];
      }
   }
   function get Semaphore()
   {
      var _loc2_;
      if(this.semaphore == null)
      {
         _loc2_ = 0;
         while(_loc2_ < this.world.StaticObjectsFront.length)
         {
            if(this.world.StaticObjectsFront[_loc2_] instanceof Race.World.Objects.StaticObjects.Semaphore)
            {
               this.semaphore = this.world.StaticObjectsFront[_loc2_];
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      return this.semaphore;
   }
   function GetCarPosition(car)
   {
      var _loc4_ = this.world.MobileObjects.length;
      var _loc2_ = 0;
      while(_loc2_ < this.world.MobileObjects.length)
      {
         if(this.world.MobileObjects[_loc2_].CheckPointsDone < car.CheckPointsDone)
         {
            _loc4_ = _loc4_ - 1;
         }
         else if(this.world.MobileObjects[_loc2_].CheckPointsDone == car.CheckPointsDone && this.world.MobileObjects[_loc2_].ToTargetPoint.magnitude() > car.ToTargetPoint.magnitude())
         {
            _loc4_ = _loc4_ - 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
}
