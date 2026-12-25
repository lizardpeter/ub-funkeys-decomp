class Daikiri.Game.Points.AlertPoint
{
   function AlertPoint(x, y, speed, alertId, nextId) /*: 7 6 5 2 3 4 */
   {
      this.Position = new Daikiri.Physics.Base.Vector(x, y);
      this.Speed = speed;
      this.AlertId = alertId;
      this.NextId = nextId;
   }
   static function CreateAlertPoints(alertPointsXML)
   {
      var _loc7_ = new Array();
      for(var _loc1_ = 0; _loc1_ < alertPointsXML.childNodes.length; _loc1_++)
      {
         _loc6_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.x);
         _loc5_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.speed);
         _loc4_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.Id);
         _loc7_.push(new Daikiri.Game.Points.AlertPoint(_loc6_, _loc5_, _loc3_, _loc4_, _loc1_ + 1 == alertPointsXML.childNodes.length ? 0 : _loc7_.length + 1));
      }
      return _loc7_;
   }
}
