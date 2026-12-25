class Daikiri.Game.Points.TargetPoint
{
   var IsFirstPoint = false;
   var actObj = null;
   function TargetPoint(x, y, speed, nextId, currentId, actObjId, defaultTileId) /*: 14 12 11 8 9 13 6 10 */
   {
      this.Position = new Daikiri.Physics.Base.Vector(x, y);
      this.Speed = speed;
      this.NextId = nextId;
      this.CurrentId = currentId;
      this.defaultTileId = defaultTileId;
      if(actObjId != undefined)
      {
         _loc3_ = Daikiri.Game.Points.TargetPoint.trackRef.world;
         _loc7_ = _loc3_.StaticObjectsBack.length;
         _loc5_ = 100000;
         _loc4_ = 0;
         for(_loc2_ = 0; _loc2_ < _loc7_; _loc2_++)
         {
            if(_loc3_.StaticObjectsBack[_loc2_].Id == actObjId)
            {
               _loc4_ = this.Position.minusNew(_loc3_.StaticObjectsBack[_loc2_].Position).magnitude();
               if(_loc4_ <= _loc5_)
               {
                  _loc5_ = _loc4_;
                  this.actObj = _loc3_.StaticObjectsBack[_loc2_];
               }
            }
         }
         _loc7_ = _loc3_.StaticObjectsFront.length;
         for(_loc2_ = 0; _loc2_ < _loc7_; _loc2_++)
         {
            if(_loc3_.StaticObjectsFront[_loc2_].Id == actObjId)
            {
               _loc4_ = this.Position.minusNew(_loc3_.StaticObjectsFront[_loc2_].Position).magnitude();
               if(_loc4_ <= _loc5_)
               {
                  _loc5_ = _loc4_;
                  this.actObj = _loc3_.StaticObjectsFront[_loc2_];
               }
            }
         }
         CLogger.trace("Racer::object assigned to point: id = " + this.actObj.Position.x + " " + this.actObj.Position.y);
      }
   }
   static function CreateTargetPoints(targetPointsXML)
   {
      var _loc8_ = new Array();
      for(var _loc1_ = 0; _loc1_ < targetPointsXML.childNodes.length; _loc1_++)
      {
         _loc7_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.x);
         _loc6_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.speed);
         if(isNaN(_loc3_))
         {
            _loc3_ = 50;
         }
         _loc4_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.actObj);
         _loc5_ = parseInt(targetPointsXML.childNodes[_loc1_].attributes.tileId);
         if(isNaN(_loc4_))
         {
            _loc4_ = null;
         }
         if(isNaN(_loc5_))
         {
            _loc5_ = null;
         }
         _loc8_.push(new Daikiri.Game.Points.TargetPoint(_loc7_, _loc6_, _loc3_, _loc1_ + 1 == targetPointsXML.childNodes.length ? 0 : _loc8_.length + 1, _loc1_, _loc4_, _loc5_));
      }
      _loc8_[0].IsFirstPoint = true;
      return _loc8_;
   }
}
