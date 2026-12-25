class Race.Game.Game
{
   var CamLogic;
   var RenderLogic;
   var RenderMovieClip;
   var camera;
   var track;
   var Initialized = false;
   var movilElapsedTime = 0;
   var Competition = false;
   var TotalLaps = 99;
   var RaceFinished = false;
   var pause = false;
   function Game()
   {
   }
   function Initialize(renderMovieClip, trackXML, bots, startDepth)
   {
      this.RenderMovieClip = renderMovieClip;
      this.track = Race.Game.Track.CreateTrack(trackXML);
      var _loc5_ = 0.05;
      var _loc4_ = 0.9;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < bots)
      {
         _loc3_ = this.track.AddCar(new Race.World.Objects.Controllers.MobileObjRcingAIController(),_loc2_,75 + _loc2_ * 25,_loc5_,_loc4_);
         _loc2_ = _loc2_ + 1;
      }
      this.RenderLogic = new Race.Visualisation.Render.TileBasedRenderer(this.track.tilesMovieClipName);
      this.camera = new Race.Visualisation.Camera();
      this.CamLogic = new Race.Visualisation.CameraLogic.MobileObjView();
      this.camera.Initialize(this.RenderLogic,this.CamLogic,this.RenderMovieClip,this.track.world,800,600);
      this.track.Initialize();
      this.Initialized = true;
      return this.track.world.MobileObjects;
   }
   function StartRace()
   {
      this.RenderLogic.Initialize(this.RenderMovieClip,this.track.world);
      this.track.Semaphore.Start();
   }
   function ProcessFrame()
   {
      if(this.pause)
      {
         return undefined;
      }
      this.track.world.MakeMovement();
      this.track.DetectTargetPoints();
      this.camera.Render();
   }
   function set Pause(pauseGame)
   {
      this.pause = pauseGame;
   }
   function startCar(car)
   {
      CLogger.trace("Game::startCar: " + car + " " + car.MobileObjMovieClip);
      if(car == null)
      {
         return undefined;
      }
      car.MobileObjMovieClip._visible = true;
      car.IsActive = true;
   }
   function stopCar(car)
   {
      CLogger.trace("Game::stopCar: " + car + " " + car.MobileObjMovieClip);
      if(car == null)
      {
         return undefined;
      }
      car.Speed = 0;
      car.IsActive = false;
   }
   function hideCar(car)
   {
      if(car == null)
      {
         return undefined;
      }
      car.MobileObjMovieClip._visible = false;
      car.IsActive = false;
      car.Speed = 0;
   }
   function initCar(car)
   {
      if(car == null)
      {
         return undefined;
      }
      car.Initialize(new Race.Physics.Base.Vector(car.InitialPosition.x,car.InitialPosition.y),car.InitialAngle);
      car.Speed = 0;
   }
   function loadCar(car, url, size, index)
   {
      if(car == null || url == null || url == "")
      {
         return undefined;
      }
      car.MobileObjMovieClip.loadMovie(url);
      car.Physics.BoundingVectorsMagnitude = size;
      car.Index = index;
   }
   function addPlayer(url, size)
   {
      CLogger.trace("Game::addPlayer: " + url + " index=" + this.track.world.MobileObjects.length);
      var _loc6_ = 0.025;
      var _loc5_ = 0.35;
      var _loc3_ = this.track.world.MobileObjects.length;
      var _loc2_ = this.track.AddCar(new Race.World.Objects.Controllers.MobileObjUserController(),_loc3_,400,_loc6_,_loc5_);
      _loc2_.PlaySounds = true;
      _loc2_.CanMove = false;
      this.CamLogic.AttachCameraTo(_loc2_);
      var _loc4_ = this.RenderMovieClip.createEmptyMovieClip("carro" + _loc3_,this.RenderMovieClip.RACE_CONTROLLER_DEPTH + _loc3_ + 1);
      _loc2_.SetMovieClip(_loc4_,this.RenderMovieClip);
      _loc4_.loadMovie(url);
      _loc2_.Physics.BoundingVectorsMagnitude = size;
      CLogger.trace("Game::addPlayer: " + _loc2_.MobileObjMovieClip._x + ":" + _loc2_.MobileObjMovieClip._y);
      return _loc2_;
   }
   function removePlayer(car)
   {
      CLogger.trace("Game::removePlayer: " + car);
      car.MobileObjMovieClip.removeMovieClip();
      this.track.world.MobileObjects.pop();
      this.CamLogic.Objetive = null;
      false;
   }
   function addFunkey(funkey)
   {
   }
   function addBot(bot, index)
   {
      var _loc2_ = this.track.world.Terrain.TerrainMovieClip.addBot(index);
      bot.car_hit_area = _loc2_;
      _loc2_._x = bot._x * 0.1;
      _loc2_._y = bot._y * 0.1;
   }
}
