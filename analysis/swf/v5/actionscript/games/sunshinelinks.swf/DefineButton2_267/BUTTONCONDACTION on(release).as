on(release){
   if(_root.getReplayHole())
   {
      trace(_currentframe);
      _root.Timer.stop();
      _root.numKick = 0;
      _root.numDone = 0;
      _root.mcPresent.txtResult.text = " ";
      _root.mcLuse._x = -30;
      _root.mcLuse2._x = -30;
      _root.mcLuse3._x = -30;
      _root.mcLuse4._x = -30;
      _root.backClip();
      _root.mcLine._visible = false;
      Mouse.show();
      _root.mcPool._x = -30;
      if(_currentframe == 4)
      {
         _root.mcLuse._visible = true;
         _root.mcLuse._x = 110;
         _root.mcLuse._y = 90;
      }
   }
}
