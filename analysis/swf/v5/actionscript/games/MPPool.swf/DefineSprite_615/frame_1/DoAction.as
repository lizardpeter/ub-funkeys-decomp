var down = false;
onMouseMove = function()
{
   if(_root.MyApp._oGameManager._bHelp)
   {
      return undefined;
   }
   var _loc2_ = Math.pow(_xmouse,2) + Math.pow(_ymouse,2) - 800;
   if(_loc2_ < 0 && Point_Eng.active)
   {
      Point_Eng._x = _xmouse;
      Point_Eng._y = _ymouse;
      _root.x_place_ball = Point_Eng._x / 4;
      _root.y_place_ball = Point_Eng._y / 4;
      _root.vector.cue._y = (- _root.x_place_ball) / 2;
   }
};
onMouseDown = function()
{
   if(_root.MyApp._oGameManager._bHelp)
   {
      return undefined;
   }
   down = true;
   var _loc2_ = Math.pow(_xmouse,2) + Math.pow(_ymouse,2) - 800;
   if(_loc2_ < 0 && Point_Eng.active)
   {
      Point_Eng._x = _xmouse;
      Point_Eng._y = _ymouse;
      _root.x_place_ball = Point_Eng._x / 4;
      _root.y_place_ball = Point_Eng._y / 4;
      _root.LEN = Math.sqrt(_root.x_place_ball * _root.x_place_ball + _root.y_place_ball * _root.y_place_ball);
      _root.vector.cue._y = (- _root.x_place_ball) / 2;
      Point_Eng.gotoAndStop(1);
      _root.SolveRotation(_root.vector._rotation);
   }
};
