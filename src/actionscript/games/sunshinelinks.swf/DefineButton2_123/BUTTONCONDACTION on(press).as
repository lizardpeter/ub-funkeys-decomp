on(press){
   if(_root.blnGame != false && _root.toFixBug > 20)
   {
      if(_root.Detect == false)
      {
         _root.Timer.ClearInterval();
         _root.setDirection();
         _root.Detect = true;
      }
      else if(_root.blnKick == true)
      {
         _root.Timer.ClearInterval();
         _root.firstSpeed(_root.mcBall._x,_root.mcBall._y,_xmouse,_ymouse);
         _root.numKick++;
         _root.moveBall();
         _root.Alfa._visible = false;
      }
   }
   _root.mcLine._visible = false;
}
