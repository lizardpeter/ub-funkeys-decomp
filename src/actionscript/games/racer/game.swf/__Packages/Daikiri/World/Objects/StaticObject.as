class Daikiri.World.Objects.StaticObject
{
   var HasClip = false;
   function StaticObject(x, y, id, scale, depth) /*: 7 6 5 2 3 4 */
   {
      this.Position = new Daikiri.Physics.Base.Vector(x, y);
      this.Id = id;
      this.Scale = scale;
      this.Depth = depth;
   }
   function Render()
   {
      this.StaticObjMovieClip.gotoAndStop(this.Id);
      this.StaticObjMovieClip._xscale = 100 * this.Scale;
      this.StaticObjMovieClip._yscale = 100;
      this.StaticObjMovieClip._x = this.Position.x;
      this.StaticObjMovieClip._y = this.Position.y;
   }
   static function CreateStaticObjectsBack(staticObjects)
   {
      var _loc4_ = new Array();
      for(var _loc1_ = 0; _loc1_ < staticObjects.childNodes[0].childNodes.length; _loc1_++)
      {
         _loc8_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.x);
         _loc7_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.y);
         _loc5_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.id);
         _loc3_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.s);
         if(isNaN(_loc3_))
         {
            _loc3_ = 1;
         }
         _loc6_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.depth);
         _loc4_.push(Daikiri.World.Objects.StaticObject.CreateInstance(staticObjects.childNodes[0].childNodes[_loc1_].attributes.type, _loc8_, _loc7_, _loc5_, _loc3_, _loc6_));
         _loc4_[_loc4_.length - 1].Render();
      }
      return _loc4_;
   }
   static function CreateStaticObjectsFront(staticObjects)
   {
      var _loc4_ = new Array();
      for(var _loc1_ = 0; _loc1_ < staticObjects.childNodes[1].childNodes.length; _loc1_++)
      {
         _loc8_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.x);
         _loc7_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.y);
         _loc5_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.id);
         _loc3_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.s);
         if(isNaN(_loc3_))
         {
            _loc3_ = 1;
         }
         _loc6_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.depth);
         _loc4_.push(Daikiri.World.Objects.StaticObject.CreateInstance(staticObjects.childNodes[1].childNodes[_loc1_].attributes.type, _loc8_, _loc7_, _loc5_, _loc3_, _loc6_));
         _loc4_[_loc4_.length - 1].Render();
      }
      return _loc4_;
   }
   static function CreateInstance(instanceType, x, y, id, scale, depth) /*: 7 6 5 4 1 2 3 */
   {
      switch(instanceType)
      {
         case "Semaphore":
            return new Daikiri.World.Objects.StaticObjects.Semaphore(x, y, id, scale, depth);
      }
      return new Daikiri.World.Objects.StaticObject(x, y, id, scale, depth);
   }
   function activateObject(car, index)
   {
      trace("activate object");
      var animFrames;
      if(this.Id == 16)
      {
         animFrames = 80;
      }
      if(this.Id == 17)
      {
         animFrames = 55;
      }
      var _loc6_ = _root.arrCarNames[index] + "_an";
      var _loc4_ = this.StaticObjMovieClip[_loc6_];
      _loc4_.gotoAndPlay(2);
      car.MobileObjMovieClip._visible = false;
      car.staticCollide = false;
      car.mobileCollide = false;
      car.isContlolled = false;
      car.Physics.affectResistance = false;
      car.Physics.EngineForce = 0;
      car.Physics.turnAngle = 0;
      if(index == 0)
      {
         car.Physics.Displacement = car.TargetPoint.Position.minusNew(car.Physics.Position);
         car.Physics.Displacement.mult(1 / (animFrames - 2));
         car.Physics.Displacement.y *= 1.666;
         car.Physics.NewDisplacement.copy(car.Physics.Displacement);
         car.Physics.CarAxis.setTo(1, 0);
         car.Physics.CarAxisAngle = car.Physics.Displacement.getAngle(car.Physics.CarAxis);
         car.Physics.NewCarAxisAngle = car.Physics.CarAxisAngle;
         car.Physics.CarAxis = Daikiri.Physics.Base.Vector.CreateVector(car.Physics.CarAxisAngle, car.Physics.CarAxisMagnitude);
      }
      else
      {
         car.Physics.Displacement = car.TargetPoint.Position.minusNew(car.Physics.Position);
         car.Physics.Displacement.mult(1 / (animFrames - 2));
         car.Physics.Displacement.y *= 1.666;
         car.Physics.NewDisplacement.copy(car.Physics.Displacement);
         car.Physics.CarAxis.setTo(1, 0);
         car.Physics.CarAxisAngle = car.Physics.Displacement.getAngle(car.Physics.CarAxis);
         car.Physics.NewCarAxisAngle = car.Physics.CarAxisAngle;
         car.Physics.CarAxis = Daikiri.Physics.Base.Vector.CreateVector(car.Physics.CarAxisAngle, car.Physics.CarAxisMagnitude);
         car.Physics.allowMove = false;
      }
      _loc4_.holder = this;
      _loc4_.animFrames = animFrames;
      _loc4_.activMOIndex = index;
      _loc4_.onEnterFrame = function()
      {
         if(this._currentframe == this.animFrames)
         {
            this.holder.finishAnimation(this.activMOIndex);
            delete this.onEnterFrame;
         }
      };
   }
   function finishAnimation(index)
   {
      var _loc3_ = _root.game.track.world.MobileObjects[index];
      _loc3_.MobileObjMovieClip._visible = true;
      _loc3_.staticCollide = true;
      _loc3_.mobileCollide = true;
      _loc3_.isContlolled = true;
      _loc3_.Physics.affectResistance = true;
      _loc3_.Physics.allowMove = true;
      trace("finishAnimation");
      _loc3_.Physics.Position.copy(_loc3_.TargetPoint.Position);
      _loc3_.Physics.NewPosition.copy(_loc3_.Physics.Position);
      var _loc4_ = undefined;
      if(this.Id == 16)
      {
         _loc4_ = 1;
      }
      if(this.Id == 17)
      {
         _loc4_ = 1;
      }
      _loc3_.Physics.Displacement.normalize;
      _loc3_.Physics.Displacement.mult(_loc4_);
   }
}
