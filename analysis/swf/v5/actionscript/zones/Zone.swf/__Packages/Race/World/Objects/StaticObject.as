class Race.World.Objects.StaticObject
{
   var Depth;
   var Id;
   var Position;
   var Scale;
   var StaticObjMovieClip;
   function StaticObject(x, y, id, scale, depth)
   {
      this.Position = new Race.Physics.Base.Vector(x,y);
      this.Id = id;
      this.Scale = scale;
      this.Depth = depth;
   }
   function Render()
   {
      this.StaticObjMovieClip.gotoAndStop(this.Id);
      this.StaticObjMovieClip._xscale = 100 * this.Scale;
      this.StaticObjMovieClip._yscale = 100 * this.Scale;
      this.StaticObjMovieClip._x = this.Position.x;
      this.StaticObjMovieClip._y = this.Position.y;
   }
   static function CreateStaticObjectsBack(staticObjects)
   {
      var _loc8_ = new Array();
      var _loc1_ = 0;
      var _loc7_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      while(_loc1_ < staticObjects.childNodes[0].childNodes.length)
      {
         _loc7_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.x);
         _loc6_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.id);
         _loc4_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.scale);
         _loc5_ = parseInt(staticObjects.childNodes[0].childNodes[_loc1_].attributes.depth);
         _loc8_.push(CreateInstance(staticObjects.childNodes[0].childNodes[_loc1_].attributes.type,_loc7_,_loc6_,_loc3_,_loc4_,_loc5_));
         _loc1_ = _loc1_ + 1;
      }
      return _loc8_;
   }
   static function CreateStaticObjectsFront(staticObjects)
   {
      var _loc8_ = new Array();
      var _loc1_ = 0;
      var _loc7_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      while(_loc1_ < staticObjects.childNodes[1].childNodes.length)
      {
         _loc7_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.x);
         _loc6_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.y);
         _loc3_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.id);
         _loc4_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.scale);
         _loc5_ = parseInt(staticObjects.childNodes[1].childNodes[_loc1_].attributes.depth);
         _loc8_.push(CreateInstance(staticObjects.childNodes[1].childNodes[_loc1_].attributes.type,_loc7_,_loc6_,_loc3_,_loc4_,_loc5_));
         _loc1_ = _loc1_ + 1;
      }
      return _loc8_;
   }
   static function CreateInstance(instanceType, x, y, id, scale, depth)
   {
      var _loc0_;
      if((_loc0_ = instanceType) !== "Race.World.Objects.StaticObjects.Semaphore")
      {
         return new Race.World.Objects.StaticObject(x,y,id,scale,depth);
      }
      return new Race.World.Objects.StaticObjects.Semaphore(x,y,id,scale,depth);
   }
}
