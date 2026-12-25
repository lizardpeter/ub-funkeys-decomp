function anim(Void)
{
   var _loc3_;
   if(!_root.PrevCalculateFinish)
   {
      if(nCount < 5)
      {
         _loc3_ = _X + nZn * 3;
         if(_loc3_ < x0)
         {
            _loc3_ = x0;
         }
         _X = _loc3_;
         nCount++;
      }
      else
      {
         nCount = 0;
         nZn *= -1;
      }
   }
   else
   {
      this.onEnterFrame = hit;
   }
}
function hit(Void)
{
   trace("VECTOR_HIT");
   var _loc2_;
   if(_X > x0)
   {
      _loc2_ = _X - 20;
      if(_loc2_ < x0)
      {
         _loc2_ = x0;
      }
      _X = _loc2_;
   }
   else
   {
      trace("VECTOR_HIT_ELSE");
      _root.cuefinished = true;
      _root.hit_done();
   }
}
var nZn = 1;
var nCount = 0;
onEnterFrame = anim;
_root.PrevO();
_root.PrevCalculate(0,_root.FRAME_MAX);
