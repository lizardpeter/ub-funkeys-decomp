class Daikiri.Game.Track
{
   function Track()
   {
      this.startGridPoints = new Array();
      this.targetPoints = new Array();
      this.alertPoints = new Array();
      this.tileTargetPoints = new Array();
   }
   static function CreateTrack(trackXML)
   {
      var _loc2_ = new Daikiri.Game.Track();
      _loc2_.world = new Daikiri.World.WorldFactory().CreateWorld(null, trackXML.firstChild.childNodes[1], trackXML.firstChild.childNodes[4], trackXML.firstChild.attributes.WorldPath);
      var _loc5_ = new Daikiri.Physics.Base.Vector(trackXML.firstChild.childNodes[5].childNodes[0].attributes.x, trackXML.firstChild.childNodes[5].childNodes[0].attributes.y);
      var _loc4_ = new Daikiri.Physics.Base.Vector(trackXML.firstChild.childNodes[5].childNodes[1].attributes.x, trackXML.firstChild.childNodes[5].childNodes[1].attributes.y);
      _loc2_.finishLine = new Daikiri.Physics.Base.Segment(_loc5_, _loc4_);
      _loc2_.tilesMovieClipName = "xTilesMovieClip";
      _loc2_.miniMapPath = trackXML.firstChild.attributes.MiniMapPath;
      var _loc7_ = trackXML.firstChild.childNodes[0];
      var _loc8_ = trackXML.firstChild.childNodes[2];
      var _loc6_ = trackXML.firstChild.childNodes[3];
      Daikiri.Game.Points.TargetPoint.trackRef = _loc2_;
      _loc2_.startGridPoints = Daikiri.Game.Points.StartGridPoint.CreateStartGridPoints(_loc7_);
      _loc2_.targetPoints = Daikiri.Game.Points.TargetPoint.CreateTargetPoints(_loc8_);
      _loc2_.alertPoints = Daikiri.Game.Points.AlertPoint.CreateAlertPoints(_loc6_);
      for(var _loc1_ = 0; _loc1_ < _loc2_.targetPoints.length; _loc1_++)
      {
         if(_loc2_.targetPoints[_loc1_].defaultTileId != undefined)
         {
            _loc2_.tileTargetPoints.push(_loc2_.targetPoints[_loc1_]);
         }
      }
      return _loc2_;
   }
   function Initialize()
   {
      for(var _loc2_ = 0; _loc2_ < this.world.MobileObjects.length; _loc2_++)
      {
         this.world.MobileObjects[_loc2_].TargetPoint = this.targetPoints[0];
         this.world.MobileObjects[_loc2_].TargetPoint.LastTarget = this.targetPoints[this.targetPoints.length - 1];
         this.world.MobileObjects[_loc2_].AlertPoint = this.alertPoints[0];
      }
   }
   function DetectTargetPoints()
   {
      for(var _loc5_ = 0; _loc5_ < this.world.MobileObjects.length; _loc5_++)
      {
         _loc4_ = this.world.MobileObjects[_loc5_];
         _loc9_ = false;
         _loc6_ = 0;
         if(_loc4_.isContlolled)
         {
            if(_loc5_ == 0 && _loc4_.TargetPoint.actObj == null && _loc4_.TargetPoint.CurrentId < 207)
            {
               _loc12_ = this.targetPoints.length;
               for(_loc7_ = 0; _loc7_ < _loc12_; _loc7_++)
               {
                  if(_loc4_.TargetPoint.LastTarget.CurrentId == _loc7_)
                  {
                  }
                  else if(Math.abs(this.targetPoints[_loc7_].Position.x - _loc4_.Physics.Position.x) < _loc4_.DetectionMargin && Math.abs(this.targetPoints[_loc7_].Position.y - _loc4_.Physics.Position.y) < _loc4_.DetectionMargin)
                  {
                     _loc6_ = 1 + _loc7_ - _loc4_.TargetPoint.CurrentId;
                     if(_loc6_ >= -20 && _loc6_ < 0)
                     {
                     }
                     else
                     {
                        if(_loc6_ < -20)
                        {
                           _loc6_ = this.targetPoints.length - _loc4_.TargetPoint.CurrentId + _loc7_ + 1;
                        }
                        if(_loc6_ > 20)
                        {
                        }
                        else
                        {
                           _loc4_.TargetPoint = this.targetPoints[_loc7_];
                           _loc9_ = true;
                        }
                     }
                  }
               }
            }
            else if(_loc4_.TargetPoint.actObj == null && _loc4_.TargetPoint.Position.distance(_loc4_.Physics.Position) < _loc4_.DetectionMargin || _loc4_.TargetPoint.actObj != null && _loc4_.TargetPoint.Position.distance(_loc4_.Physics.Position) < 97)
            {
               _loc6_ = 1;
               _loc9_ = true;
            }
            if(_loc9_)
            {
               _loc10_ = _loc4_.TargetPoint;
               _loc13_ = this.targetPoints[_loc4_.TargetPoint.NextId];
               _loc4_.TargetPoint = _loc13_;
               _loc4_.TargetPoint.LastTarget = _loc10_;
               _loc4_.TargetSpeed = _loc13_.Speed;
               if(_loc5_ != 0)
               {
                  _loc8_ = 1 + 0.03 * _loc5_ + 0.2 * (this.world.MobileObjects[0].CheckPointsDone - _loc4_.CheckPointsDone);
                  if(_loc8_ < 0.002 + 0.003 * _loc5_)
                  {
                     _loc8_ = 0.002 + 0.003 * _loc5_;
                  }
                  if(_loc8_ > 1.4 + 0.03 * _loc5_)
                  {
                     _loc8_ = 1.4 + 0.03 * _loc5_;
                  }
                  _loc4_.TargetSpeed *= _loc8_;
                  if(_loc5_ == 2)
                  {
                     trace("AIRatio  " + _loc8_);
                  }
               }
               if(_loc5_ == 0)
               {
                  trace("ACHIEVED " + _loc4_.TargetPoint.CurrentId);
               }
               if(_loc10_.actObj != undefined)
               {
                  _loc10_.actObj.activateObject(_loc4_, _loc5_);
               }
               if(_root.course == "Casa_Christo")
               {
                  if(_loc4_.TargetPoint.Speed == 30)
                  {
                     _loc4_.CheckFinishLine = true;
                  }
                  else
                  {
                  }
               }
               else
               {
                  _loc4_.CheckFinishLine = _loc4_.TargetPoint.CurrentId == 0;
               }
               if(!_root.game.RaceFinished)
               {
                  _loc11_ = _loc4_.TargetPoint.CurrentId + this.targetPoints.length * (this.world.MobileObjects[_loc5_].Laps.GetActualLapNumber() - 1);
                  if(_loc4_.CheckPointsDone <= _loc11_)
                  {
                     _loc4_.CheckPointsDone = _loc11_;
                  }
               }
               if(_root.course == "Casa_Christo" && _loc4_.TargetPoint.IsFirstPoint)
               {
                  trace("\t\t\tfreezeCar");
                  _loc4_.isContlolled = false;
                  _loc4_.Physics.Displacement.mult(8 / _loc4_.Physics.Displacement.magnitude());
                  _loc4_.Physics.EngineForce = 0.5;
                  _loc4_.Physics.turnAngle = 0.031 - _loc5_ * 0.008;
                  _global.setTimeout(this, "freezeCar", 2500, _loc4_);
               }
            }
         }
         if(_loc5_ == 0)
         {
            for(_loc7_ = 0; _loc7_ < this.tileTargetPoints.length; _loc7_++)
            {
               if(this.tileTargetPoints[_loc7_].Position.distance(this.world.MobileObjects[_loc5_].Physics.Position) < this.world.MobileObjects[_loc5_].DetectionMargin)
               {
                  this.world.Terrain.DefaultTileId = this.tileTargetPoints[_loc7_].defaultTileId;
               }
            }
         }
      }
   }
   function freezeCar(theCar)
   {
      theCar.Physics.Displacement.mult(0);
      theCar.Physics.NewDisplacement.mult(0);
      theCar.Physics.allowMove = false;
      theCar.MobileObjController = null;
   }
   function CheckOutOfTrack()
   {
      for(var _loc2_ = 0; _loc2_ < this.world.MobileObjects.length; _loc2_++)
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
               if(this.world.MobileObjects[_loc2_].isContlolled)
               {
                  this.world.MobileObjects[_loc2_].Physics.Position.x = this.world.MobileObjects[_loc2_].TargetPoint.LastTarget.Position.x;
                  this.world.MobileObjects[_loc2_].Physics.Position.y = this.world.MobileObjects[_loc2_].TargetPoint.LastTarget.Position.y;
               }
            }
         }
      }
   }
   function CheckWatchDog() /*: 10 */
   {
      for(var _loc6_ = 1; _loc6_ < this.world.MobileObjects.length; _loc6_++)
      {
         _loc3_ = this.world.MobileObjects[_loc6_];
         _loc3_.Physics.arrXCoords.unshift(_loc3_.Physics.Position.x);
         _loc3_.Physics.arrYCoords.unshift(_loc3_.Physics.Position.y);
         if(_loc3_.Physics.arrXCoords.length > 150)
         {
            _loc3_.Physics.arrXCoords.pop();
         }
         if(_loc3_.Physics.arrYCoords.length > 150)
         {
            _loc3_.Physics.arrYCoords.pop();
         }
         if(_loc3_.Physics.allowMove && _loc3_.isContlolled)
         {
            if(Math.abs(_loc3_.Physics.arrXCoords[0] - _loc3_.Physics.arrXCoords[30]) < 20 && Math.abs(_loc3_.Physics.arrYCoords[0] - _loc3_.Physics.arrYCoords[30]) < 20)
            {
               _loc7_ = false;
               _loc4_ = {x: _loc3_.TargetPoint.LastTarget.Position.x, y: _loc3_.TargetPoint.LastTarget.Position.y};
               _root.terrain.swapContainer.localToGlobal(_loc4_);
               if(_loc4_.x > -50 && _loc4_.x < 850 && _loc4_.y > -50 && _loc4_.y < 650)
               {
                  _loc7_ = true;
               }
               _loc5_ = false;
               _loc4_ = {x: _loc3_.Physics.Position.x, y: _loc3_.Physics.Position.y};
               _root.terrain.swapContainer.localToGlobal(_loc4_);
               if(_loc4_.x > -50 && _loc4_.x < 850 && _loc4_.y > -50 && _loc4_.y < 650)
               {
                  _loc5_ = true;
               }
               if(_loc5_)
               {
                  if(Math.abs(_loc3_.Physics.arrXCoords[0] - _loc3_.Physics.arrXCoords[149]) < 20 && Math.abs(_loc3_.Physics.arrYCoords[0] - _loc3_.Physics.arrYCoords[149]) < 20)
                  {
                     _loc3_.Physics.Position.copy(_loc3_.TargetPoint.LastTarget.Position);
                     trace("watchDog 5sec. " + _loc3_.TargetPoint.CurrentId);
                  }
               }
               if(!_loc7_ && !_loc5_)
               {
                  _loc3_.Physics.Position.copy(_loc3_.TargetPoint.LastTarget.Position);
                  trace("watchDog 1sec. " + _loc3_.TargetPoint.CurrentId);
               }
            }
         }
      }
   }
   function ShowOffTrackMessage(object, uimanager)
   {
      var _loc1_ = Math.round((object.OutOfTrackFrames - 50) / 40);
      _loc1_ = _loc1_ < 0 ? 0 : _loc1_;
      uimanager.ShowOffTrackMessage(_loc1_);
   }
   function AddCar(controller, gridPos, detectionMargin, engineForceAcc, maxEngineForce, turnSpeed, returnTurnSpeed) /*: 11 9 6 7 10 8 5 4 */
   {
      var _loc3_ = new Daikiri.World.Objects.MobileObject();
      _loc3_.Initialize(this.startGridPoints[gridPos].Position, this.startGridPoints[gridPos].Angle, controller, detectionMargin);
      _loc3_.Physics.engineForceAcc = engineForceAcc;
      _loc3_.Physics.maxEngineForce = maxEngineForce;
      if(_root.arrCarNames[this.world.MobileObjects.length] != "taejo_street")
      {
         _loc3_.Physics.BoundingVectorsMagnitude = 55;
      }
      if(returnTurnSpeed != undefined)
      {
         _loc3_.Physics.ReturnTurnSpeed = returnTurnSpeed;
      }
      if(turnSpeed != undefined)
      {
         _loc3_.Physics.turnSpeed = turnSpeed;
      }
      this.world.MobileObjects.push(_loc3_);
      return _loc3_;
   }
   function DetectAlertPoints(object, uiManager)
   {
      if(object.AlertPoint.Position.distance(object.Physics.Position) < 400)
      {
         uiManager.ShowAlertPoint(object.AlertPoint.AlertId);
         object.AlertPoint = this.alertPoints[object.AlertPoint.NextId];
      }
   }
   function get Semaphore()
   {
      if(this.semaphore == null)
      {
         for(_loc2_ = 0; _loc2_ < this.world.StaticObjectsFront.length; _loc2_++)
         {
            if(this.world.StaticObjectsFront[_loc2_] instanceof Daikiri.World.Objects.StaticObjects.Semaphore)
            {
               this.semaphore = this.world.StaticObjectsFront[_loc2_];
            }
         }
      }
      return this.semaphore;
   }
   function GetCarPosition(car)
   {
      var _loc4_ = this.world.MobileObjects.length;
      for(var _loc2_ = 0; _loc2_ < this.world.MobileObjects.length; _loc2_++)
      {
         if(this.world.MobileObjects[_loc2_].CheckPointsDone < car.CheckPointsDone)
         {
            _loc4_--;
         }
         else if(this.world.MobileObjects[_loc2_].CheckPointsDone == car.CheckPointsDone && this.world.MobileObjects[_loc2_].ToTargetPoint.magnitude() > car.ToTargetPoint.magnitude())
         {
            _loc4_--;
         }
         else
         {
         }
      }
      return _loc4_;
   }
}
