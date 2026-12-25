stop();
onEnterFrame = function()
{
   var _loc1_ = _root;
   var _loc2_ = _parent;
   if(_loc1_._ymouse > 550 or _loc2_.myMouseBack || _loc1_._currentframe == 9)
   {
      _visible = false;
      mMouse = true;
      Mouse.show();
   }
   else if(_loc1_._ymouse < 40 && _loc1_._xmouse > 750 or _loc2_.myMouseBack)
   {
      _visible = false;
      mMouse = true;
      Mouse.show();
   }
   else if(_loc1_._xmouse > 800 or _loc2_.myMouseBack)
   {
      _visible = false;
      mMouse = true;
      Mouse.show();
   }
   else if(_loc2_.ImPaused)
   {
   }
   else
   {
      _visible = true;
      startDrag(this, 1, 25, 25, 770, 450);
      mMouse = false;
      Mouse.hide();
   }
};
