function getBlockWays(blockID)
{
   var _loc0_;
   var _loc2_;
   if(typeof (_loc0_ = blockID) != typeof (_loc2_ = 1) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,true,true,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 2) ? false : _loc0_ == _loc2_)
   {
      var arr = [false,true,true,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 3) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,true,false,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 4) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,true,true,false];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 5) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,false,true,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 6) ? false : _loc0_ == _loc2_)
   {
      var arr = [false,false,true,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 7) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,false,false,true];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 8) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,true,false,false];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 9) ? false : _loc0_ == _loc2_)
   {
      var arr = [false,true,true,false];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 10) ? false : _loc0_ == _loc2_)
   {
      var arr = [true,false,true,false];
      return arr;
   }
   if(typeof _loc0_ != typeof (_loc2_ = 11) ? false : _loc0_ == _loc2_)
   {
      var arr = [false,true,false,true];
      return arr;
   }
}
