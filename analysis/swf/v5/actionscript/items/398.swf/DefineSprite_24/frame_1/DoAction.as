function applyGlowFilter(objectToApply)
{
   objectToApply._parent.sector1.filters = 0;
   objectToApply._parent.sector2.filters = 0;
   objectToApply._parent.sector3.filters = 0;
   objectToApply._parent.sector4.filters = 0;
   objectToApply._parent.sector5.filters = 0;
   var _loc2_;
   if(objectToApply._rotation < 20 && objectToApply._rotation > -52)
   {
      _loc2_ = new Array();
      _loc2_.push(objectToApply._parent.myGlowFilter);
      objectToApply._parent.sector1.filters = _loc2_;
   }
   if(objectToApply._rotation > 20 && objectToApply._rotation < 92)
   {
      _loc2_ = new Array();
      _loc2_.push(objectToApply._parent.myGlowFilter);
      objectToApply._parent.sector2.filters = _loc2_;
   }
   if(objectToApply._rotation > 92 && objectToApply._rotation < 164)
   {
      _loc2_ = new Array();
      _loc2_.push(objectToApply._parent.myGlowFilter);
      objectToApply._parent.sector3.filters = _loc2_;
   }
   if(objectToApply._rotation > 164 || objectToApply._rotation < -124)
   {
      _loc2_ = new Array();
      _loc2_.push(objectToApply._parent.myGlowFilter);
      objectToApply._parent.sector4.filters = _loc2_;
   }
   if(objectToApply._rotation > -124 && objectToApply._rotation < -52)
   {
      _loc2_ = new Array();
      _loc2_.push(objectToApply._parent.myGlowFilter);
      objectToApply._parent.sector5.filters = _loc2_;
   }
}
stop();
var myGlowFilter = new flash.filters.GlowFilter(16777215,0.4,23,23,2,5,true,false);
