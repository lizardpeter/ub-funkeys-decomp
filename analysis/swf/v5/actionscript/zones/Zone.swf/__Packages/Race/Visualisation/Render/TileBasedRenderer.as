class Race.Visualisation.Render.TileBasedRenderer implements Race.Visualisation.Render.RenderLogic
{
   var MobileObjectDisplayer;
   var RenderAreaHeight;
   var RenderAreaWidth;
   var RenderMovieClip;
   var TileDisplayer;
   var TilesMovieClipName;
   function TileBasedRenderer(tilesMovieClipName)
   {
      this.TilesMovieClipName = tilesMovieClipName;
   }
   function Initialize(renderMovieClip, world)
   {
      this.RenderMovieClip = renderMovieClip;
      var _loc2_ = this.RenderMovieClip.createEmptyMovieClip("worldDetectors",this.RenderMovieClip.RACE_HITAREA_DEPTH);
      _loc2_.loadMovie(world.worldPath);
      _loc2_._xscale = 1000;
      _loc2_._yscale = 1000;
      world.Terrain.SetMovieClip(_loc2_);
      _loc2_._visible = false;
      this.MobileObjectDisplayer = new Race.Visualisation.Render.MobileObjectDisplayer();
      this.MobileObjectDisplayer.Initialize(this.RenderMovieClip,world);
   }
   function SetRenderAreaSize(width, height)
   {
      this.RenderAreaHeight = height;
      this.RenderAreaWidth = width;
   }
   function RenderArea(areaStartX, areaStartY)
   {
      this.TileDisplayer.Render(areaStartX,areaStartY);
      this.MobileObjectDisplayer.Render(areaStartX,areaStartY);
   }
}
