function init(__id, __w, __h)
{
   var _loc2_ = this.attachMovie("menu_" + __id + "_mc", "bg_mc", 1);
   var _loc5_ = __w - _loc2_.lt_mc._width - _loc2_.rt_mc._width;
   var _loc6_ = __h - _loc2_.lt_mc._height - _loc2_.rt_mc._height;
   var _loc4_ = _loc2_.lt_mc._x + _loc2_.lt_mc._width;
   var _loc3_ = _loc2_.lt_mc._y + _loc2_.lt_mc._height;
   var _loc8_ = _loc4_ + _loc5_;
   var _loc7_ = _loc3_ + _loc6_;
   _loc2_.lt_mc._x = 0;
   _loc2_.lt_mc._y = 0;
   _loc2_.l_mc._x = 0;
   _loc2_.l_mc._y = _loc3_;
   _loc2_.l_mc._height = _loc6_;
   _loc2_.lb_mc._x = 0;
   _loc2_.lb_mc._y = _loc7_;
   _loc2_.t_mc._x = _loc4_;
   _loc2_.t_mc._y = 0;
   _loc2_.t_mc._width = _loc5_;
   _loc2_.c_mc._x = _loc4_;
   _loc2_.c_mc._y = _loc3_;
   _loc2_.c_mc._width = _loc5_;
   _loc2_.c_mc._height = _loc6_;
   _loc2_.b_mc._x = _loc4_;
   _loc2_.b_mc._y = _loc7_;
   _loc2_.b_mc._width = _loc5_;
   _loc2_.rt_mc._x = _loc8_;
   _loc2_.rt_mc._y = 0;
   _loc2_.r_mc._x = _loc8_;
   _loc2_.r_mc._y = _loc3_;
   _loc2_.r_mc._height = _loc6_;
   _loc2_.rb_mc._x = _loc8_;
   _loc2_.rb_mc._y = _loc7_;
}
