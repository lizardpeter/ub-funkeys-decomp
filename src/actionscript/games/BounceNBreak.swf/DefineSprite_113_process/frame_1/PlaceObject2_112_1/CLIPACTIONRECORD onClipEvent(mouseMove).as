onClipEvent(mouseMove){
   if(_root.gamestate == _root.gamest && !_root.ispaused)
   {
      Mouse.hide();
   }
   else
   {
      Mouse.show();
   }
   if(_root.gamestate == _root.gamest && _root.ispaused == 0)
   {
      if(_root._xmouse < _root.myRight - (_root.bat_mc._width / 2 - 20) && _root._xmouse > _root.myLeft + (_root.bat_mc._width / 2 - 20))
      {
         _root.bat_mc._x = _root._xmouse;
      }
      else
      {
         Mouse.show();
         if(_root.bat_mc._x > _root.myRight / 2)
         {
            _root.bat_mc._x = _root.myRight - (_root.bat_mc._width / 2 - 20);
         }
         else
         {
            _root.bat_mc._x = _root.myLeft + (_root.bat_mc._width / 2 - 20);
         }
      }
      if(_root._ymouse > _root.myTop && _root._ymouse < _root.myBottom)
      {
         Mouse.hide();
      }
      else
      {
         Mouse.show();
      }
   }
   updateAfterEvent();
}
