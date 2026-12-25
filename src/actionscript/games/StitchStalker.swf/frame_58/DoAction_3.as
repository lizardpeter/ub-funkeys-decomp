function getBlockWays(blockID)
{
   switch(blockID)
   {
      case 1:
         _loc1_ = [true, true, true, true];
         return _loc1_;
         break;
      case 2:
         _loc1_ = [false, true, true, true];
         return _loc1_;
         break;
      case 3:
         _loc1_ = [true, true, false, true];
         return _loc1_;
         break;
      case 4:
         _loc1_ = [true, true, true, false];
         return _loc1_;
         break;
      case 5:
         _loc1_ = [true, false, true, true];
         return _loc1_;
         break;
      case 6:
         _loc1_ = [false, false, true, true];
         return _loc1_;
         break;
      case 7:
         _loc1_ = [true, false, false, true];
         return _loc1_;
         break;
      case 8:
         _loc1_ = [true, true, false, false];
         return _loc1_;
         break;
      case 9:
         _loc1_ = [false, true, true, false];
         return _loc1_;
         break;
      case 10:
         _loc1_ = [true, false, true, false];
         return _loc1_;
         break;
      case 11:
         _loc1_ = [false, true, false, true];
         return _loc1_;
         break;
   }
}
