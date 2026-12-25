class Daikiri.Game.Game
{
   var Competition;
   var RenderMovieClip;
   var TotalLaps;
   var camera;
   var movil;
   var pause;
   var timer;
   var track;
   var uiManager;
   var Initialized = false;
   var movilElapsedTime = 0;
   var RaceFinished = false;
   function Game()
   {
   }
   function Initialize(renderMovieClip, iuMClip, courseName, bots, totalLaps, competition)
   {
      var _loc3_;
      if(_root.course == "Casa_Christo")
      {
         _loc3_ = new XML(_root.casaXMLStr);
      }
      else
      {
         _loc3_ = new XML(_root.GPXMLStr);
      }
      this.RenderMovieClip = renderMovieClip;
      var IUMC = iuMClip;
      var temp = this;
      _loc3_.onLoad = function()
      {
         temp.Start(temp.RenderMovieClip,IUMC,this,bots,totalLaps,competition);
      };
      _loc3_.ignoreWhite = true;
      _loc3_.loaded = true;
      _loc3_.onLoad(true);
   }
   function Start(renderMovieClip, iuMClip, trackXML, bots, totalLaps, competition)
   {
      this.TotalLaps = totalLaps;
      this.Competition = competition;
      this.track = Daikiri.Game.Track.CreateTrack(trackXML);
      this.uiManager = new Daikiri.Game.UIManager(iuMClip);
      this.uiManager.Start(this.Competition,bots + 1,totalLaps,this.track.miniMapPath);
      var _loc11_ = 0.035;
      var _loc10_ = 0.8;
      var _loc4_ = 0.06;
      var _loc3_ = 1;
      var _loc5_ = 0.035;
      var _loc6_ = 0.07;
      this.movil = this.track.AddCar(new Daikiri.World.Objects.Controllers.MobileObjUserController(),0,400,_loc11_,_loc10_);
      this.movil.PlaySounds = true;
      var _loc2_ = 0;
      while(_loc2_ < bots)
      {
         _loc4_ = 0.06;
         _loc3_ = 1;
         _loc4_ += random(100) / 2000 - 0.025;
         _loc3_ += random(100) / 300 - 0.2;
         this.track.AddCar(new Daikiri.World.Objects.Controllers.MobileObjRcingAIController(),_loc2_ + 1,75,_loc4_,_loc3_,_loc5_,_loc6_);
         _loc2_ = _loc2_ + 1;
      }
      var _loc8_ = new Daikiri.Visualisation.Render.TileBasedRenderer(this.track.tilesMovieClipName);
      _loc8_.Initialize(this.RenderMovieClip,this.track.world);
      this.camera = new Daikiri.Visualisation.Camera();
      var _loc9_ = new Daikiri.Visualisation.CameraLogic.MobileObjView();
      _loc9_.AttachCameraTo(this.movil);
      this.track.Initialize();
      this.camera.Initialize(_loc8_,_loc9_,this.RenderMovieClip,this.track.world,800,600);
      this.Initialized = true;
   }
   function StartRace()
   {
      this.uiManager.SetMinimapDots(this.track.world.MobileObjects);
      this.camera.Render();
   }
   function RaceStarted()
   {
      this.camera.Render();
      if(_root.raceStarted)
      {
         this.timer = new Daikiri.Game.Timer();
         this.timer.Start();
         return true;
      }
      return false;
   }
   function ProcessFrame()
   {
      if(this.pause)
      {
         return undefined;
      }
      this.track.world.MakeMovement();
      if(!this.RaceFinished)
      {
         this.uiManager.SetCarPosition(this.track.GetCarPosition(this.movil));
         this.track.DetectAlertPoints(this.movil,this.uiManager);
      }
      this.track.CheckOutOfTrack();
      this.track.CheckWatchDog();
      this.track.ShowOffTrackMessage(this.movil,this.uiManager);
      this.track.DetectTargetPoints();
      this.uiManager.SetGauges(this.movil.Speed);
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < this.track.world.MobileObjects.length)
      {
         this.uiManager.MoveMinimapDot(this.track.world.MobileObjects,_loc3_);
         if(this.track.world.MobileObjects[_loc3_].CheckFinishLine)
         {
            if(this.track.finishLine.Intersect(this.track.world.MobileObjects[_loc3_].Physics.Position,this.track.world.MobileObjects[_loc3_].Physics.Position.plusNew(this.track.world.MobileObjects[_loc3_].Physics.Displacement)))
            {
               this.track.world.MobileObjects[_loc3_].Laps.AddLap(this.timer);
               this.track.world.MobileObjects[_loc3_].CheckFinishLine = false;
               if(this.track.world.MobileObjects[_loc3_] == this.movil)
               {
                  if(this.Competition && this.track.world.MobileObjects[_loc3_].Laps.GetActualLapNumber() - 1 == this.TotalLaps)
                  {
                     if(!this.RaceFinished)
                     {
                        this.RaceFinished = true;
                        this.track.world.MobileObjects[_loc3_].DetectionMargin = 80;
                        this.track.world.MobileObjects[_loc3_].SetMobileObjController(new Daikiri.World.Objects.Controllers.MobileObjRcingAIController());
                        this.uiManager.PlayRaceCompletedAnimation(this.timer.ElapsedTime,this.track.GetCarPosition(this.track.world.MobileObjects[_loc3_]));
                        _root.setScore(this.timer.ElapsedTime.elapsedMS,this.track.GetCarPosition(this.movil));
                        _loc4_ = this.timer.ElapsedTime;
                        _loc4_.Substract(this.movilElapsedTime);
                        this.uiManager.SetTimer(_loc4_);
                     }
                  }
                  else
                  {
                     this.uiManager.SetLapNumber(this.track.world.MobileObjects[_loc3_].Laps.GetActualLapNumber());
                  }
                  if(!this.RaceFinished)
                  {
                     this.movilElapsedTime = this.track.world.MobileObjects[_loc3_].Laps.GetTotalElapsedTime();
                     this.uiManager.LapCompleted(this.track.world.MobileObjects[_loc3_].Laps.GetLastLapTime(),this.track.world.MobileObjects[_loc3_].Laps.GetActualLapNumber() - 1,this.track.world.MobileObjects[_loc3_].Laps.GetBestLapTime());
                  }
               }
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      if(this.timer.UpdateClock && !this.RaceFinished)
      {
         this.timer.Tick();
         _loc4_ = this.timer.ElapsedTime;
         _loc4_.Substract(this.movilElapsedTime);
         this.uiManager.SetTimer(_loc4_);
      }
      this.camera.Render();
   }
   function set Pause(pauseGame)
   {
      this.pause = pauseGame;
      if(this.pause)
      {
         this.timer.Pause();
      }
      else
      {
         this.timer.Play();
      }
   }
}
