class Race.Visualisation.Render.StaticObjectDisplayer
{
   function StaticObjectDisplayer()
   {
   }
   function Initialize(backgroundObjClip, foregroundObjClip, w)
   {
      this.world = w;
      for(var _loc2_ = 0; _loc2_ < this.world.StaticObjectsBack.length; _loc2_++)
      {
         this.world.StaticObjectsBack[_loc2_].StaticObjMovieClip = backgroundObjClip.attachMovie("staticObject", "static" + _loc2_, backgroundObjClip.getNextHighestDepth());
         this.world.StaticObjectsBack[_loc2_].Render();
      }
      for(_loc2_ = 0; _loc2_ < this.world.StaticObjectsFront.length; _loc2_++)
      {
         this.world.StaticObjectsFront[_loc2_].StaticObjMovieClip = foregroundObjClip.attachMovie("staticObject", "static" + _loc2_, foregroundObjClip.getNextHighestDepth());
         this.world.StaticObjectsFront[_loc2_].Render();
      }
   }
   function Render(areaStartX, areaStartY)
   {
   }
}
