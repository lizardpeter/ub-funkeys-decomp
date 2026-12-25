class Daikiri.Visualisation.Render.StaticObjectDisplayer
{
   function StaticObjectDisplayer()
   {
   }
   function Initialize(backgroundObjClip, foregroundObjClip, w)
   {
      this.world = w;
      var _loc6_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      for(var _loc4_ = 0; _loc4_ < this.world.StaticObjectsBack.length; _loc4_++)
      {
         this.world.StaticObjectsBack[_loc4_].Render();
      }
      var _loc2_ = this.world.StaticObjectsBack;
      var _loc7_ = undefined;
      for(_loc4_ = 0; _loc4_ < _loc2_.length - 1; _loc4_++)
      {
         _loc6_ = _loc2_[_loc4_].Position.y;
         _loc5_ = _loc4_;
         for(_loc3_ = _loc4_ + 1; _loc3_ < _loc2_.length; _loc3_++)
         {
            if(_loc2_[_loc3_].Position.y < _loc6_)
            {
               _loc6_ = _loc2_[_loc3_].Position.y;
               _loc5_ = _loc3_;
            }
         }
         _loc7_ = _loc2_[_loc4_];
         _loc2_[_loc4_] = _loc2_[_loc5_];
         _loc2_[_loc5_] = _loc7_;
         _loc2_[_loc4_].Depth = _loc4_ + 1;
      }
      for(_loc4_ = 0; _loc4_ < this.world.StaticObjectsFront.length; _loc4_++)
      {
         this.world.StaticObjectsFront[_loc4_].Render();
      }
      _loc2_ = this.world.StaticObjectsFront;
      for(_loc4_ = 0; _loc4_ < _loc2_.length - 1; _loc4_++)
      {
         _loc6_ = _loc2_[_loc4_].Position.y;
         _loc5_ = _loc4_;
         for(_loc3_ = _loc4_ + 1; _loc3_ < _loc2_.length; _loc3_++)
         {
            if(_loc2_[_loc3_].Position.y < _loc6_)
            {
               _loc6_ = _loc2_[_loc3_].Position.y;
               _loc5_ = _loc3_;
            }
         }
         _loc7_ = _loc2_[_loc4_];
         _loc2_[_loc4_] = _loc2_[_loc5_];
         _loc2_[_loc5_] = _loc7_;
         _loc2_[_loc4_].Depth = _loc4_ + 1;
      }
   }
   function Render(areaStartX, areaStartY)
   {
   }
}
