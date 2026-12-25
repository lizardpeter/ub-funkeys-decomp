class Race.Visualisation.Render.StaticObjectDisplayer
{
   var world;
   function StaticObjectDisplayer()
   {
   }
   function Initialize(backgroundObjClip, foregroundObjClip, w)
   {
      this.world = w;
      var _loc2_ = 0;
      while(_loc2_ < this.world.StaticObjectsBack.length)
      {
         this.world.StaticObjectsBack[_loc2_].StaticObjMovieClip = backgroundObjClip.attachMovie("staticObject","static" + _loc2_,backgroundObjClip.getNextHighestDepth());
         this.world.StaticObjectsBack[_loc2_].Render();
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this.world.StaticObjectsFront.length)
      {
         this.world.StaticObjectsFront[_loc2_].StaticObjMovieClip = foregroundObjClip.attachMovie("staticObject","static" + _loc2_,foregroundObjClip.getNextHighestDepth());
         this.world.StaticObjectsFront[_loc2_].Render();
         _loc2_ = _loc2_ + 1;
      }
   }
   function Render(areaStartX, areaStartY)
   {
   }
}
