class Race.World.Terrain.Terrain
{
   var TerrainMovieClip;
   var outSurface;
   var trackSurface;
   function Terrain()
   {
      this.Initialize();
   }
   function SetMovieClip(mc)
   {
      this.TerrainMovieClip = mc;
   }
   function GetSurfaceInfo(x, y)
   {
      var _loc2_ = new Object();
      _loc2_.x = x * 0.1;
      _loc2_.y = y * 0.1;
      this.TerrainMovieClip.track.localToGlobal(_loc2_);
      if(this.TerrainMovieClip.track.hitTest(_loc2_.x,_loc2_.y,true))
      {
         return this.trackSurface;
      }
      return this.outSurface;
   }
   function IsTerrain(x, y)
   {
      var _loc2_ = new Object();
      _loc2_.x = x * 0.1;
      _loc2_.y = y * 0.1;
      this.TerrainMovieClip.collision.localToGlobal(_loc2_);
      if(this.TerrainMovieClip.collision.hitTest(_loc2_.x,_loc2_.y,true))
      {
         return false;
      }
      return true;
   }
   function IsFunkey(x, y)
   {
      var _loc2_ = new Object();
      _loc2_.x = x * 0.1;
      _loc2_.y = y * 0.1;
      this.TerrainMovieClip.localToGlobal(_loc2_);
      if(this.TerrainMovieClip.funkey_mc.hitTest(_loc2_.x,_loc2_.y,true))
      {
         return false;
      }
      return true;
   }
   function Initialize()
   {
      this.trackSurface = new Race.Physics.Surface.SurfaceInfo();
      this.trackSurface.slipperyLimit = 6.5;
      this.trackSurface.rollingResistance = 0.013;
      this.trackSurface.slipperyResistance = 0.1;
      this.trackSurface.checkStaticCollisions = true;
      this.trackSurface.insideTrack = true;
      this.outSurface = new Race.Physics.Surface.SurfaceInfo();
      this.outSurface.slipperyLimit = 4;
      this.outSurface.rollingResistance = 0.06;
      this.outSurface.slipperyResistance = 0.13;
      this.outSurface.checkStaticCollisions = true;
      this.outSurface.insideTrack = false;
   }
}
