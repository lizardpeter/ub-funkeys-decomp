class grid.Geom extends grid.CBase
{
   var koefB;
   var taN;
   var x0;
   var y0;
   var phi = 0.4363323129985824;
   function Geom(ph, xc0, yc0)
   {
      super();
      this.phi = ph;
      this.taN = Math.tan(this.phi);
      this.calsB(xc0,yc0);
   }
   function calsB(xc0, yc0)
   {
      this.koefB = yc0 - this.taN * xc0;
      this.x0 = xc0;
      this.y0 = yc0;
   }
   function moveX(x)
   {
      return x * this.taN + this.koefB;
   }
   function moveY(y)
   {
      return (y - this.koefB) / this.taN;
   }
   function newXY(xx, yy, f, xc1, yc1)
   {
      var _loc1_ = {x:0,y:0};
      _loc1_.x = xx * Math.cos(f) - yy * Math.sin(f) + xc1;
      _loc1_.y = xx * Math.sin(f) + yy * Math.cos(f) + yc1;
      return _loc1_;
   }
}
