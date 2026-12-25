trace("FRAME 2 OF KICKER HENRY");
_root.createEmptyMovieClip("powerMover",701);
_root.powerMover.startTime = 0;
_root.powerMover.endTime = 0;
_root.powerMover.startY = 0;
_root.powerMover.endY = 0;
_root.maxPowerModifier = 0;
_root.powerMover.mousedown = true;
_root.maxPowerModifier = 0;
_root.povArr = new Array();
_root.povArr[0] = _root._ymouse;
_root.powerMover.onEnterFrame = function()
{
   var _loc3_;
   if(this.mousedown)
   {
      _root.povArr.unshift(this._ymouse);
      if(_root.povArr.length >= 20)
      {
         _root.povArr.pop();
      }
      _root.powerModifier = Math.ceil(Math.sqrt(10 + Math.sqrt(Math.abs(_root.povArr[_root.povArr.length - 1] - _root._ymouse))) * 8) - 27;
      if(_root.maxPowerModifier > _root.powerModifier)
      {
         _root.powerModifier = _root.maxPowerModifier;
      }
      else
      {
         _root.maxPowerModifier = _root.powerModifier;
      }
      _loc3_ = Math.floor((_root.normPowerFrames + 2 * _root.bonusPower) * (_root.powerModifier / _root.maxPower));
      trace(" \tpowerModifier " + _root.powerModifier + "  powFrame " + _loc3_ + " maxPowerModifier " + _root.maxPowerModifier);
      if(_loc3_ < 8)
      {
         trace(_loc3_);
      }
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      if(_loc3_ > 30)
      {
         _loc3_ = 30;
      }
      _root.mcPower.gotoAndStop(_loc3_);
      _root.powerModifier = _loc3_ - 7;
   }
};
_root.powerMover.onMouseDown = function()
{
   trace("_POWER>MOUSE");
   if(_root.frameMc.mc_sound.hitTest(_root._xmouse,_root._ymouse,true))
   {
      return undefined;
   }
   if(_root.frameMc.btn_help.hitTest(_root._xmouse,_root._ymouse,true))
   {
      return undefined;
   }
   this.mousedown = true;
   _root.maxPowerModifier = 0;
   _root.povArr = new Array();
   _root.povArr[0] = _root._ymouse;
   _root.powerMover.onMouseUp = _root.powerMover.onRollOut = _root.powerMover.onReleaseOutside = function()
   {
      this.mouseup = true;
      _root.doButtonPressed();
      _root.kicker.henry.play();
      removeMovieClip(this);
   };
};
var interval;
