function fillCan(__color)
{
   var _loc2_ = __color;
   this.paint_mc.clear();
   this.paint_mc.lineStyle(0, _loc2_, 100);
   this.paint_mc.moveTo(0, 0);
   this.paint_mc.beginFill(_loc2_, 100);
   this.paint_mc.lineTo(40, 0);
   this.paint_mc.lineTo(40, 40);
   this.paint_mc.lineTo(0, 40);
   this.paint_mc.lineTo(0, 0);
   this.paint_mc.endFill();
}
stop();
if(this._parent.hColor != null)
{
   fillCan(this._parent.hColor);
}
