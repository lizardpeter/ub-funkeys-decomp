class Daikiri.Game.Points.StartGridPoint
{
   function StartGridPoint(x, y, angle) /*: 5 4 3 2 */
   {
      this.Position = new Daikiri.Physics.Base.Vector(x, y);
      this.Angle = angle;
   }
   static function CreateStartGridPoints(startGridPointXML)
   {
      var _loc6_ = new Array();
      for(var _loc1_ = 0; _loc1_ < startGridPointXML.childNodes.length; _loc1_++)
      {
         _loc5_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.x);
         _loc4_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(startGridPointXML.childNodes[_loc1_].attributes.angle) * 3.141592653589793 / 180;
         _loc6_.push(new Daikiri.Game.Points.StartGridPoint(_loc5_, _loc4_, _loc3_));
      }
      return _loc6_;
   }
}
