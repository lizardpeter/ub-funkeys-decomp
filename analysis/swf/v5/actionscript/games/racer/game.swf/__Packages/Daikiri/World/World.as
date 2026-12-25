class Daikiri.World.World
{
   var MobileObjects;
   var StaticObjects;
   var StaticObjectsBack;
   var StaticObjectsFront;
   var Terrain;
   var visObjsCnt = 0;
   function World()
   {
      this.MobileObjects = new Array();
      this.StaticObjectsBack = new Array();
      this.StaticObjectsFront = new Array();
      this.StaticObjects = new Array();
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
      if(mobileObjectType === "car")
      {
         return undefined;
      }
   }
   function MakeMovement()
   {
      var _loc15_ = 0;
      var _loc13_;
      var _loc16_;
      var _loc12_;
      while(_loc15_ < this.MobileObjects.length)
      {
         this.MobileObjects[_loc15_].CanMove = true;
         this.MobileObjects[_loc15_].SurfaceInfo = this.Terrain.GetSurfaceInfo(this.MobileObjects[_loc15_].Physics.HeadingVector.x,this.MobileObjects[_loc15_].Physics.HeadingVector.y);
         this.MobileObjects[_loc15_].ToTargetPoint = this.MobileObjects[_loc15_].TargetPoint.Position.minusNew(this.MobileObjects[_loc15_].Physics.Position);
         if(this.MobileObjects[_loc15_].isContlolled)
         {
            this.MobileObjects[_loc15_].MobileObjController.ProcessControl();
         }
         this.MobileObjects[_loc15_].CalculateMovement();
         if(this.MobileObjects[_loc15_].SurfaceInfo.checkStaticCollisions && this.MobileObjects[_loc15_].staticCollide && (!this.Terrain.IsTerrain(this.MobileObjects[_loc15_].Physics.HeadingVectorL.x,this.MobileObjects[_loc15_].Physics.HeadingVectorL.y) || !this.Terrain.IsTerrain(this.MobileObjects[_loc15_].Physics.HeadingVectorR.x,this.MobileObjects[_loc15_].Physics.HeadingVectorR.y)))
         {
            if(this.MobileObjects[_loc15_].PlaySounds)
            {
               _loc13_ = this.MobileObjects[_loc15_].Physics.Displacement.magnitude();
            }
            if(_loc13_ > 4)
            {
               _loc16_ = this.MobileObjects[_loc15_].MobileObjMovieClip.attachMovie("mcDust","mcDust",50);
               _loc12_ = new Daikiri.Physics.Base.Vector(0,0);
               _loc12_.plus(this.MobileObjects[_loc15_].Physics.HeadingVector);
               _loc12_.minus(this.MobileObjects[_loc15_].Physics.Position);
               _loc16_._x = _loc12_.x;
               _loc16_._y = _loc12_.y;
               _loc16_.gotoAndPlay(3);
               if(_loc13_ > 8)
               {
                  Daikiri.Game.SoundManager.GetInstance().PlaySound("carToObstHeavy",0,1,_loc13_ * 8);
               }
               else
               {
                  Daikiri.Game.SoundManager.GetInstance().PlaySound("carToObstLight",0,1,_loc13_ * 8);
               }
            }
            this.MobileObjects[_loc15_].Physics.Displacement.mult(-0.38);
            this.MobileObjects[_loc15_].CalculateMovement();
            this.MobileObjects[_loc15_].CanMove = false;
         }
         _loc15_ = _loc15_ + 1;
      }
      _loc15_ = 0;
      var _loc3_;
      var _loc6_;
      var _loc14_;
      var _loc9_;
      var _loc7_;
      var _loc8_;
      var _loc4_;
      var _loc5_;
      var _loc11_;
      var _loc10_;
      while(_loc15_ < this.MobileObjects.length)
      {
         if(!(_loc15_ == 0 || !this.MobileObjects[_loc15_].mobileCollide))
         {
            _loc3_ = 0;
            while(_loc3_ < this.MobileObjects.length)
            {
               if(!(_loc3_ == _loc15_ || !this.MobileObjects[_loc3_].mobileCollide))
               {
                  this.MobileObjects[_loc15_].IngoreIndex = -1;
                  _loc6_ = this.MobileObjects[_loc3_].Physics.CalcPenetration(this.MobileObjects[_loc15_].Physics.Position,this.MobileObjects[_loc15_].Physics.HeadingVectorL);
                  if(_loc6_ == null)
                  {
                     _loc6_ = this.MobileObjects[_loc3_].Physics.CalcPenetration(this.MobileObjects[_loc15_].Physics.Position,this.MobileObjects[_loc15_].Physics.HeadingVectorR);
                  }
                  if(_loc6_ != null)
                  {
                     _loc6_.mult(0.9);
                     if(this.MobileObjects[_loc15_].IngoreIndex != _loc3_)
                     {
                        this.MobileObjects[_loc3_].IngoreIndex = _loc15_;
                        _loc14_ = this.MobileObjects[_loc15_].Physics.Displacement.minusNew(this.MobileObjects[_loc3_].Physics.Displacement);
                        _loc6_.mult(0.6);
                        this.MobileObjects[_loc15_].Physics.NewPosition.minus(_loc6_);
                        this.MobileObjects[_loc3_].Physics.NewPosition.plus(_loc6_);
                        _loc9_ = _loc14_.magnitude();
                        if((this.MobileObjects[_loc15_].PlaySounds || this.MobileObjects[_loc3_].PlaySounds) && Math.abs(_loc9_) > 4)
                        {
                           _loc7_ = _loc9_ * 8;
                           _loc7_ = _loc7_ <= 100 ? _loc7_ : 100;
                           if(_loc9_ > 10)
                           {
                              _root.soundObj.PlaySound("carToCarHeavy",0,1,_loc7_);
                           }
                           else
                           {
                              _root.soundObj.PlaySound("carToCarLight",0,1,_loc7_);
                           }
                        }
                        _loc8_ = 0.6;
                        _loc4_ = 20;
                        _loc5_ = 20;
                        _loc11_ = this.MobileObjects[_loc15_].Physics.NewDisplacement.multNew((_loc5_ - _loc8_ * _loc4_) / (_loc5_ + _loc4_));
                        _loc11_.plus(this.MobileObjects[_loc3_].Physics.NewDisplacement.multNew(_loc4_ * (1 + _loc8_) / (_loc5_ + _loc4_)));
                        _loc10_ = this.MobileObjects[_loc3_].Physics.NewDisplacement.multNew((_loc4_ - _loc8_ * _loc5_) / (_loc5_ + _loc4_));
                        _loc10_.plus(this.MobileObjects[_loc15_].Physics.NewDisplacement.multNew(_loc5_ * (1 + _loc8_) / (_loc5_ + _loc4_)));
                        this.MobileObjects[_loc3_].Physics.NewDisplacement.copy(_loc10_);
                        this.MobileObjects[_loc15_].Physics.NewDisplacement.copy(_loc11_);
                     }
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc15_ = _loc15_ + 1;
      }
      _loc15_ = 0;
      while(_loc15_ < this.MobileObjects.length)
      {
         if(this.MobileObjects[_loc15_].CanMove)
         {
            this.MobileObjects[_loc15_].Move();
         }
         _loc15_ = _loc15_ + 1;
      }
   }
}
