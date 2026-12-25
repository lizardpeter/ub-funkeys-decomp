class Daikiri.Game.Points.StartGridPoint
{
   var Angle;
   var Position;
   function StartGridPoint(x, y, angle)
   {
      this.Position = new Daikiri.Physics.Base.Vector(x,y);
      this.Angle = angle;
   }
   static function CreateStartGridPoints(startGridPointXML)
   {
      var _loc6_ = new Array();
      var _loc1_ = 0;
      var _loc5_;
      var _loc4_;
      var _loc3_;
      while(_loc1_ < startGridPointXML.childNodes.length)
      {
         _loc5_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.x);
         _loc4_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.angle) * 3.141592653589793 / 180;
         _loc6_.push(new Daikiri.Game.Points.StartGridPoint(_loc5_,_loc4_,_loc3_));
         _loc1_ = _loc1_ + 1;
      }
      return _loc6_;
   }
}
