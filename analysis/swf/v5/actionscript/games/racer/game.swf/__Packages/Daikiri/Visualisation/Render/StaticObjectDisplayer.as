class Daikiri.Visualisation.Render.StaticObjectDisplayer
{
   var world;
   function StaticObjectDisplayer()
   {
   }
   function Initialize(backgroundObjClip, foregroundObjClip, w)
   {
      this.world = w;
      var _loc6_;
      var _loc3_;
      var _loc5_;
      var _loc4_ = 0;
      while(_loc4_ < this.world.StaticObjectsBack.length)
      {
         this.world.StaticObjectsBack[_loc4_].Render();
         _loc4_ = _loc4_ + 1;
      }
      var _loc2_ = this.world.StaticObjectsBack;
      var _loc7_;
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length - 1)
      {
         _loc6_ = _loc2_[_loc4_].Position.y;
         _loc5_ = _loc4_;
         _loc3_ = _loc4_ + 1;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].Position.y < _loc6_)
            {
               _loc6_ = _loc2_[_loc3_].Position.y;
               _loc5_ = _loc3_;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc7_ = _loc2_[_loc4_];
         _loc2_[_loc4_] = _loc2_[_loc5_];
         _loc2_[_loc5_] = _loc7_;
         _loc2_[_loc4_].Depth = _loc4_ + 1;
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < this.world.StaticObjectsFront.length)
      {
         this.world.StaticObjectsFront[_loc4_].Render();
         _loc4_ = _loc4_ + 1;
      }
      _loc2_ = this.world.StaticObjectsFront;
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length - 1)
      {
         _loc6_ = _loc2_[_loc4_].Position.y;
         _loc5_ = _loc4_;
         _loc3_ = _loc4_ + 1;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].Position.y < _loc6_)
            {
               _loc6_ = _loc2_[_loc3_].Position.y;
               _loc5_ = _loc3_;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc7_ = _loc2_[_loc4_];
         _loc2_[_loc4_] = _loc2_[_loc5_];
         _loc2_[_loc5_] = _loc7_;
         _loc2_[_loc4_].Depth = _loc4_ + 1;
         _loc4_ = _loc4_ + 1;
      }
   }
   function Render(areaStartX, areaStartY)
   {
   }
}
