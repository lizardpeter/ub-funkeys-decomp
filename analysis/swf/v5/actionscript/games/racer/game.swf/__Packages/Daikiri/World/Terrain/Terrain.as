class Daikiri.World.Terrain.Terrain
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
      _loc2_.x = x / 10;
      _loc2_.y = y / 10;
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
      _loc2_.x = x / 10;
      _loc2_.y = y / 10;
      var _loc4_ = Math.floor(_loc2_.x / this.TerrainMovieClip.colWidth);
      var _loc3_ = Math.floor(_loc2_.y / this.TerrainMovieClip.rowHeight);
      this.TerrainMovieClip.localToGlobal(_loc2_);
      if(this.TerrainMovieClip["col" + _loc4_ + _loc3_].hitTest(_loc2_.x,_loc2_.y,true))
      {
         return false;
      }
      return true;
   }
   function Initialize()
   {
      this.trackSurface = new Daikiri.Physics.Surface.SurfaceInfo();
      this.trackSurface.slipperyLimit = 6.5;
      this.trackSurface.rollingResistance = 0.013;
      this.trackSurface.slipperyResistance = 0.1;
      this.trackSurface.checkStaticCollisions = true;
      this.trackSurface.insideTrack = true;
      this.outSurface = new Daikiri.Physics.Surface.SurfaceInfo();
      this.outSurface.slipperyLimit = 4;
      this.outSurface.rollingResistance = 0.06;
      this.outSurface.slipperyResistance = 0.13;
      this.outSurface.checkStaticCollisions = true;
      this.outSurface.insideTrack = false;
   }
}
