stop();
if(this._parent.hColor != null)
{
   var hColor = this._parent.hColor;
   this.paint_mc.clear();
   this.paint_mc.lineStyle(0, hColor, 100);
   this.paint_mc.moveTo(0, 0);
   this.paint_mc.beginFill(hColor, 100);
   this.paint_mc.lineTo(40, -40);
   this.paint_mc.lineTo(40, 40);
   this.paint_mc.lineTo(-40, 40);
   this.paint_mc.lineTo(-40, -40);
   this.paint_mc.endFill();
}
