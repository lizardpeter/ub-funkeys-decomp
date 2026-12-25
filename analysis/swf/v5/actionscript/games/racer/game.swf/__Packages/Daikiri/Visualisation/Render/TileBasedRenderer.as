class Daikiri.Visualisation.Render.TileBasedRenderer implements Daikiri.Visualisation.Render.RenderLogic
{
   var MobileObjectDisplayer;
   var RenderAreaHeight;
   var RenderAreaWidth;
   var RenderMovieClip;
   var StaticObjectDisplayer;
   var TileDisplayer;
   var TilesMovieClipName;
   function TileBasedRenderer(tilesMovieClipName)
   {
      this.TilesMovieClipName = tilesMovieClipName;
   }
   function Initialize(renderMovieClip, world)
   {
      this.RenderMovieClip = renderMovieClip;
      var _loc2_ = this.RenderMovieClip.worldDetectors;
      _loc2_._xscale = 1000;
      _loc2_._yscale = 1000;
      world.Terrain.SetMovieClip(_loc2_);
      _loc2_._visible = false;
      var _loc7_ = this.RenderMovieClip.Tiles;
      this.TileDisplayer = new Daikiri.Visualisation.Render.TileDisplayer();
      this.TileDisplayer.Initialize(renderMovieClip,world,this.TilesMovieClipName);
      var _loc5_ = this.RenderMovieClip.backContainer;
      var _loc4_ = this.RenderMovieClip.swapContainer;
      var _loc6_ = this.RenderMovieClip.frontContainer;
      this.StaticObjectDisplayer = new Daikiri.Visualisation.Render.StaticObjectDisplayer();
      this.StaticObjectDisplayer.Initialize(_loc5_,_loc6_,world);
      this.MobileObjectDisplayer = new Daikiri.Visualisation.Render.MobileObjectDisplayer();
      this.MobileObjectDisplayer.Initialize(_loc4_,world);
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
