class Daikiri.Game.Points.AlertPoint
{
   var AlertId;
   var NextId;
   var Position;
   var Speed;
   function AlertPoint(x, y, speed, alertId, nextId)
   {
      this.Position = new Daikiri.Physics.Base.Vector(x,y);
      this.Speed = speed;
      this.AlertId = alertId;
      this.NextId = nextId;
   }
   static function CreateAlertPoints(alertPointsXML)
   {
      var _loc7_ = new Array();
      var _loc1_ = 0;
      var _loc6_;
      var _loc5_;
      var _loc3_;
      var _loc4_;
      while(_loc1_ < alertPointsXML.childNodes.length)
      {
         _loc6_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.x);
         _loc5_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.speed);
         _loc4_ = parseInt(alertPointsXML.childNodes[_loc1_].attributes.Id);
         _loc7_.push(new Daikiri.Game.Points.AlertPoint(_loc6_,_loc5_,_loc3_,_loc4_,_loc1_ + 1 != alertPointsXML.childNodes.length ? _loc7_.length + 1 : 0));
         _loc1_ = _loc1_ + 1;
      }
      return _loc7_;
   }
}
