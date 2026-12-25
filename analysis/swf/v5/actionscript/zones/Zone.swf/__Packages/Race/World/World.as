class Race.World.World
{
   var MobileObjects;
   var StaticObjectsBack;
   var StaticObjectsFront;
   var Terrain;
   function World()
   {
      this.MobileObjects = new Array();
      this.StaticObjectsBack = new Array();
      this.StaticObjectsFront = new Array();
   }
   function GetController(controllerType)
   {
      switch(controllerType)
      {
         case "user":
            return undefined;
         case "ai":
            return undefined;
         default:
            return;
      }
   }
   function GetMobileObject(mobileObjectType, mc)
   {
      var _loc0_;
      if((_loc0_ = mobileObjectType) === "car")
      {
         return undefined;
      }
   }
   function MakeMovement()
   {
      var _loc9_ = 0;
      while(_loc9_ < this.MobileObjects.length)
      {
         if(this.MobileObjects[_loc9_].IsActive)
         {
            this.MobileObjects[_loc9_].CanMove = true;
            this.MobileObjects[_loc9_].SurfaceInfo = this.Terrain.GetSurfaceInfo(this.MobileObjects[_loc9_].Physics.Position.x,this.MobileObjects[_loc9_].Physics.Position.y);
            this.MobileObjects[_loc9_].ToTargetPoint = this.MobileObjects[_loc9_].targetPoint.Position.minusNew(this.MobileObjects[_loc9_].Physics.Position);
            this.MobileObjects[_loc9_].MobileObjController.ProcessControl();
            this.MobileObjects[_loc9_].CalculateMovement();
            if(this.MobileObjects[_loc9_].SurfaceInfo.checkStaticCollisions && !this.Terrain.IsTerrain(this.MobileObjects[_loc9_].Physics.HeadingVector.x,this.MobileObjects[_loc9_].Physics.HeadingVector.y))
            {
               if(this.MobileObjects[_loc9_].PlaySounds)
               {
                  Race.Game.SoundManager.GetInstance().PlaySound("crash",0,1);
               }
               this.MobileObjects[_loc9_].Physics.Displacement.mult(-0.2);
               this.MobileObjects[_loc9_].CalculateMovement();
               this.MobileObjects[_loc9_].CanMove = false;
            }
            if(this.MobileObjects[_loc9_].SurfaceInfo.checkStaticCollisions && !this.Terrain.IsFunkey(this.MobileObjects[_loc9_].Physics.HeadingVector.x,this.MobileObjects[_loc9_].Physics.HeadingVector.y))
            {
               if(this.MobileObjects[_loc9_].PlaySounds)
               {
                  Race.Game.SoundManager.GetInstance().PlaySound("crash",0,1);
               }
               this.MobileObjects[_loc9_].Physics.Displacement.mult(-0.2);
               this.MobileObjects[_loc9_].CalculateMovement();
               this.MobileObjects[_loc9_].CanMove = false;
               this.MobileObjects[_loc9_].renderMovieClip.carCollision(this.MobileObjects[_loc9_]);
            }
         }
         _loc9_ = _loc9_ + 1;
      }
      _loc9_ = 0;
      var _loc2_;
      var _loc5_;
      var _loc10_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      var _loc8_;
      var _loc7_;
      while(_loc9_ < this.MobileObjects.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.MobileObjects.length)
         {
            if(_loc2_ != _loc9_)
            {
               this.MobileObjects[_loc9_].IngoreIndex = -1;
               if((_loc5_ = this.MobileObjects[_loc2_].Physics.CalcPenetration(this.MobileObjects[_loc9_].Physics.Position,this.MobileObjects[_loc9_].Physics.HeadingVector)) != null)
               {
                  _loc5_.mult(0.9);
                  if(this.MobileObjects[_loc9_].IngoreIndex != _loc2_)
                  {
                     this.MobileObjects[_loc2_].IngoreIndex = _loc9_;
                     _loc10_ = this.MobileObjects[_loc9_].Physics.Displacement.minusNew(this.MobileObjects[_loc2_].Physics.Displacement);
                     _loc5_.mult(0.6);
                     this.MobileObjects[_loc9_].Physics.NewPosition.minus(_loc5_);
                     this.MobileObjects[_loc2_].Physics.NewPosition.plus(_loc5_);
                     if(this.MobileObjects[_loc9_].PlaySounds || this.MobileObjects[_loc2_].PlaySounds)
                     {
                        Race.Game.SoundManager.GetInstance().PlaySound("crash",0,1);
                     }
                     _loc6_ = 0.6;
                     _loc3_ = 20;
                     _loc4_ = 20;
                     _loc8_ = this.MobileObjects[_loc9_].Physics.NewDisplacement.multNew((_loc4_ - _loc6_ * _loc3_) / (_loc4_ + _loc3_));
                     _loc8_.plus(this.MobileObjects[_loc2_].Physics.NewDisplacement.multNew(_loc3_ * (1 + _loc6_) / (_loc4_ + _loc3_)));
                     _loc7_ = this.MobileObjects[_loc2_].Physics.NewDisplacement.multNew((_loc3_ - _loc6_ * _loc4_) / (_loc4_ + _loc3_));
                     _loc7_.plus(this.MobileObjects[_loc9_].Physics.NewDisplacement.multNew(_loc4_ * (1 + _loc6_) / (_loc4_ + _loc3_)));
                     this.MobileObjects[_loc2_].Physics.NewDisplacement.copy(_loc7_);
                     this.MobileObjects[_loc9_].Physics.NewDisplacement.copy(_loc8_);
                  }
               }
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc9_ = _loc9_ + 1;
      }
      _loc9_ = 0;
      while(_loc9_ < this.MobileObjects.length)
      {
         if(this.MobileObjects[_loc9_].CanMove && this.MobileObjects[_loc9_].IsActive)
         {
            this.MobileObjects[_loc9_].Move();
         }
         _loc9_ = _loc9_ + 1;
      }
   }
}
