stop();
_root.createEmptyMovieClip("powerMover",701);
_root.powerMover.startTime = 0;
_root.powerMover.endTime = 0;
_root.powerMover.startY = 0;
_root.powerMover.endY = 0;
_root.maxPowerModifier = 0;
_root.povArr = new Array();
_root.povArr[0] = _root._ymouse;
this.powerMover.mouseIsDown = false;
this.mouseup = false;
this.mouseIsDown = false;
nextFrameToPlay = 0;
frameToAdd = 1;
_root.powerMover.onEnterFrame = function()
{
   if(this.mouseup)
   {
      _root.TimeoutOn = false;
      _root.action = "power";
      _root.doButtonPressed();
      _root.kickLeft.henry.radicaKicker.inKicker.play();
      _root.kickLeft.henry.radicaKicker.play();
      _root.kickLeft.henry.play();
      removeMovieClip(this);
   }
   if(_root.helpRadicaIsShown)
   {
      return undefined;
   }
   nextFrameToPlay += frameToAdd;
   if(nextFrameToPlay > 30)
   {
      frameToAdd = -1;
   }
   if(nextFrameToPlay < 2)
   {
      frameToAdd = 1;
   }
   _root.mcPower.gotoAndStop(nextFrameToPlay + 2);
};
_root.powerMover.onMouseDown = function()
{
   trace("onMouseDown");
   if(_root.frameMc.mc_sound.hitTest(_root._xmouse,_root._ymouse,true))
   {
      return undefined;
   }
   if(_root.frameMc.btn_help.hitTest(_root._xmouse,_root._ymouse,true))
   {
      return undefined;
   }
   if(_root._xmouse > 195 && _root._xmouse < 255 && _root._ymouse > 12 && _root._ymouse < 72)
   {
      return undefined;
   }
   if(_root._xmouse > 719 && _root._ymouse < 94)
   {
      return undefined;
   }
   if(_root.helpRadicaIsShown)
   {
      return undefined;
   }
   this.yPosition = _root._ymouse;
   this.mouseIsDown = true;
   _root.maxPowerModifier = 0;
   _root.povArr = new Array();
   _root.povArr[0] = _root._ymouse;
};
_root.powerMover.onMouseUp = function()
{
   if(!this.mouseIsDown || _root.helpRadicaIsShown)
   {
      return undefined;
   }
   trace("onMouseUp");
   this.mouseup = true;
};
var interval;
stop();
