class Race.Game.Points.TargetPoint
{
   var IsFirstPoint = false;
   function TargetPoint(x, y, speed, nextId, currentId) /*: 7 5 4 2 3 6 */
   {
      this.Position = new Race.Physics.Base.Vector(x, y);
      this.Speed = speed;
      this.NextId = nextId;
      this.CurrentId = currentId;
   }
   static function CreateTargetPoints(targetPointsXML)
   {
      var _loc6_ = new Array();
      for(var _loc1_ = 0; _loc1_ < targetPointsXML.childNodes.length; _loc1_++)
      {
         _loc5_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.x);
         _loc4_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.y);
         if(targetPointsXML.childNodes[_loc1_].attributes.speed == null)
         {
            _loc3_ = 50;
         }
         else
         {
            _loc3_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.speed);
         }
         _loc6_.push(new Race.Game.Points.TargetPoint(_loc5_, _loc4_, _loc3_, _loc1_ + 1 == targetPointsXML.childNodes.length ? 0 : _loc6_.length + 1, _loc1_));
      }
      _loc6_[0].IsFirstPoint = true;
      return _loc6_;
   }
}
