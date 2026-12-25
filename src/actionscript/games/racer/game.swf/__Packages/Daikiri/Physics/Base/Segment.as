class Daikiri.Physics.Base.Segment
{
   function Segment(p1, p2) /*: 4 3 2 */
   {
      this.p1 = p1;
      this.p2 = p2;
   }
   function Intersect(p3, p4)
   {
      var _loc5_ = ((this.p1.y - p3.y) * (p4.x - p3.x) - (this.p1.x - p3.x) * (p4.y - p3.y)) / ((this.p2.x - this.p1.x) * (p4.y - p3.y) - (this.p2.y - this.p1.y) * (p4.x - p3.x));
      var _loc4_ = ((this.p1.y - p3.y) * (this.p2.x - this.p1.x) - (this.p1.x - p3.x) * (this.p2.y - this.p1.y)) / ((this.p2.x - this.p1.x) * (p4.y - p3.y) - (this.p2.y - this.p1.y) * (p4.x - p3.x));
      return _loc4_ > 0 && _loc4_ < 1 && _loc5_ > 0 && _loc5_ < 1;
   }
   function Penetration(p3, p4)
   {
      var _loc4_ = ((this.p1.y - p3.y) * (p4.x - p3.x) - (this.p1.x - p3.x) * (p4.y - p3.y)) / ((this.p2.x - this.p1.x) * (p4.y - p3.y) - (this.p2.y - this.p1.y) * (p4.x - p3.x));
      var _loc5_ = ((this.p1.y - p3.y) * (this.p2.x - this.p1.x) - (this.p1.x - p3.x) * (this.p2.y - this.p1.y)) / ((this.p2.x - this.p1.x) * (p4.y - p3.y) - (this.p2.y - this.p1.y) * (p4.x - p3.x));
      if(_loc5_ > 0 && _loc5_ < 1 && _loc4_ > 0 && _loc4_ < 1)
      {
         _loc6_ = new Daikiri.Physics.Base.Vector(this.p1.x + _loc4_ * (this.p2.x - this.p1.x), this.p1.y + _loc4_ * (this.p2.y - this.p1.y));
         return p4.minusNew(_loc6_);
      }
      else
      {
         return null;
      }
   }
}
