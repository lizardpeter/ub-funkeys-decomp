function setScore(time, pos)
{
   var _loc4_ = null;
   var _loc1_ = null;
   var _loc3_ = null;
   if(course == "Casa_Christo")
   {
      _loc1_ = 180;
      _loc3_ = 15000;
   }
   else
   {
      _loc1_ = 140;
      _loc3_ = 30000;
   }
   var _loc2_ = time / 1000;
   if(_loc2_ < _loc1_ + 1)
   {
      _loc2_ = _loc1_ + 1;
   }
   _loc4_ = Math.round(_loc3_ / (_loc2_ - _loc1_) * (opponentsNumber + 2 - pos));
   trace("time = " + time + " " + _loc3_ + " " + _loc1_ + " " + _loc2_ + " " + opponentsNumber + " " + pos);
   trace("envEnd  " + _loc4_);
   ui.mcScore.txtScore.text = _loc4_;
   ui.mcScore.play();
   toSendScore = _loc4_;
   trace("calculated score " + toSendScore);
   blnFinishingRide = true;
}
function envEnd()
{
   blnFinishingRide = false;
   soundObj.revToMed.stop();
   soundObj.revToHigh.stop();
   soundObj.engineMed.stop();
   soundObj.engineHigh.stop();
   soundObj.engineIdle.stop();
   _quality = "BEST";
   controllerSound.setVolume(0);
   trace("sent score " + toSendScore);
   _parent.setScore(toSendScore);
   _parent.gameOver();
}
function processCarJump()
{
   if(!game.RaceFinished && !game.pause && !blnJump && car.isContlolled && world.Terrain.IsTerrain(car.Physics.HeadingVector.x,car.Physics.HeadingVector.y))
   {
      blnJump = true;
      car.mobileCollide = false;
      tricksCount--;
      car.MobileObjMovieClip.attachMovie("mcCarShadow","mcCarShadow",100);
      car.Physics.ApplyForce(car.Physics.CarAxis.normalize().mult(50));
      soundObj.PlaySound("jack",0,1,100);
      car.MobileObjMovieClip.jumpVel = -11;
      car.MobileObjMovieClip.carY = car.MobileObjMovieClip.Carroceria._y;
      car.MobileObjMovieClip.onEnterFrame = function()
      {
         this.Carroceria._y += this.jumpVel;
         this.jumpVel += 1;
         if(this.Carroceria._y > this.carY)
         {
            _root.car.mobileCollide = true;
            this.mcCarShadow.removeMovieClip();
            this.Carroceria._y = this.carY;
            setTimeout(_root,"endJump",1500);
            delete this.onEnterFrame;
         }
      };
   }
}
function endJump()
{
   blnJump = false;
}
function processBlades()
{
   if(!blnBlades && !game.RaceFinished && !game.pause && car.isContlolled)
   {
      trace("Blade spin");
      blnBlades = true;
      tricksCount--;
      setTimeout(this,"endBlades",1500);
      car.MobileObjMovieClip.attachMovie("mcBlades","mcBlades",100,{_x:-50,_y:-45});
      soundObj.PlaySound("blade",0,1,100);
      checkBladesOpponents();
      setTimeout(this,"checkBladesOpponents",400);
   }
}
function checkBladesOpponents()
{
   var _loc4_ = 1;
   var _loc2_;
   var _loc3_;
   var _loc5_;
   while(_loc4_ <= opponentsNumber)
   {
      _loc2_ = world.MobileObjects[_loc4_];
      if(!_loc2_.MobileObjController.ArriveAt.suspendControl && (Math.abs(_loc2_.Physics.CarAxisAngle - car.Physics.CarAxisAngle) < 0.9 || Math.abs(_loc2_.Physics.CarAxisAngle - car.Physics.CarAxisAngle) > 5.4))
      {
         _loc3_ = car.Physics.CarAxis.getAngle(_loc2_.Physics.Position.minusNew(car.Physics.Position));
         _loc3_ = Math.abs(_loc3_);
         if(_loc3_ > 0.5 && _loc3_ < 2.641592653589793)
         {
            _loc5_ = car.Physics.Position.distance(_loc2_.Physics.Position);
            if(_loc5_ < (2 - Math.sin(_loc3_)) * 110)
            {
               _loc2_.MobileObjController.ArriveAt.suspendControl = true;
               _loc2_.Physics.turnSpeed *= 8;
               setTimeout(this,"stopOpponentSpin",3600,_loc2_);
               _loc2_.Physics.ApplyForce(_loc2_.Physics.CarAxis.normalize().mult(-35));
            }
         }
      }
      _loc4_ = _loc4_ + 1;
   }
   if(blnBlades)
   {
      setTimeout(this,"checkBladesOpponents",400);
   }
}
function endBlades()
{
   car.MobileObjMovieClip.mcBlades.removeMovieClip();
   blnBlades = false;
}
function stopOpponentSpin(obj)
{
   obj.MobileObjController.ArriveAt.suspendControl = false;
   obj.MobileObjController.ArriveAt.turnTimes = 0;
   obj.Physics.turnSpeed /= 8;
}
function processHook()
{
   var _loc6_;
   var _loc7_;
   var _loc4_;
   var _loc8_;
   var _loc3_;
   var _loc5_;
   if(!game.RaceFinished && !game.pause && !blnHook && car.isContlolled)
   {
      _loc6_ = 500;
      _loc7_ = null;
      _loc4_ = 1;
      while(_loc4_ <= opponentsNumber)
      {
         _loc8_ = world.MobileObjects[_loc4_];
         _loc3_ = horAzim(_loc8_.Physics.Position.x,_loc8_.Physics.Position.y,car.Physics.Position.x,car.Physics.Position.y);
         _loc3_ -= horAzim(car.Physics.CarAxis.x,car.Physics.CarAxis.y,0,0);
         _loc3_ = Math.abs(_loc3_);
         if(_loc8_.isContlolled && _loc3_ < 0.9 || _loc3_ > 5.383185307179586)
         {
            _loc5_ = _loc8_.Physics.Position.minusNew(car.Physics.Position).magnitude();
            if(_loc5_ < _loc6_)
            {
               _loc7_ = _loc8_;
               _loc6_ = _loc5_;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      if(_loc7_ != null)
      {
         _loc8_ = _loc7_;
         trace("PROCESS HOOK");
         tricksCount--;
         blnHook = true;
         hookedCar = _loc8_;
         soundObj.PlaySound("hook",0,1,100);
         car.MobileObjMovieClip.attachMovie("mcHook","mcHook",car.MobileObjMovieClip.getNextHighestDepth());
         hook = car.MobileObjMovieClip.mcHook;
         hook._x = hookStartX;
         hook._y = hookStartY;
         hookedCar.CarAxisAndle = car.CarAxisAndle;
         hookState = 1;
         setTimeout(this,"checkHookState",2000);
         car.MobileObjMovieClip.createEmptyMovieClip("dc",1000);
         car.MobileObjMovieClip.onEnterFrame = function()
         {
            _root.moveHook();
         };
      }
   }
}
function moveHook()
{
   trace("MOVE HOOK");
   var _loc3_ = new Daikiri.Physics.Base.Vector(hook._x,hook._y);
   var _loc2_ = hookedCar.Physics.Position.minusNew(car.Physics.Position);
   hook._rotation = horAzim(_loc3_.x,- _loc3_.y,0,0) / 3.141592653589793 * -180;
   var _loc4_;
   if(hookState == 1)
   {
      if(!hookedCar.isContlolled)
      {
         hookState = 3;
         return undefined;
      }
      if(Math.abs(hook._x - _loc2_.x) + Math.abs(hook._y - _loc2_.y) < 30)
      {
         hook._x = _loc2_.x;
         hook._y = _loc2_.y;
         car.Physics.ApplyForce(car.Physics.CarAxis.normalize().mult(50));
         hookState = 2;
         setTimeout(this,"setHookState",500,3);
         trace("\t\tHOOKED");
      }
      else
      {
         _loc4_ = _loc2_.minusNew(_loc3_).multNew(25 / _loc2_.minusNew(_loc3_).magnitude());
         hook._x += _loc4_.x;
         hook._y += _loc4_.y;
      }
   }
   else if(hookState == 2)
   {
      hook._x = _loc2_.x;
      hook._y = _loc2_.y;
   }
   else if(hookState == 3)
   {
      _loc4_ = _loc3_.multNew(-1).multNew(25 / _loc3_.magnitude());
      hook._x += _loc4_.x;
      hook._y += _loc4_.y;
      if(Math.abs(hook._x) + Math.abs(hook._y) < 30)
      {
         trace("\t\tend hook");
         hook.removeMovieClip();
         hookState = 0;
         blnHook = false;
         delete car.MobileObjMovieClip.onEnterFrame;
      }
   }
   car.MobileObjMovieClip.dc.clear();
   car.MobileObjMovieClip.dc.lineStyle(2,0);
   car.MobileObjMovieClip.dc.moveTo(0,0);
   car.MobileObjMovieClip.dc.lineTo(hook._x,hook._y);
}
function setHookState(numState)
{
   hookState = numState;
}
function checkHookState()
{
   if(hookState == 1)
   {
      trace("checkHookState");
      hookState = 3;
   }
}
function horAzim(destX, destY, sourceX, sourceY)
{
   var _loc1_ = Math.atan((destY - sourceY) / (destX - sourceX));
   if(destX < sourceX)
   {
      _loc1_ += 3.141592653589793;
   }
   if(_loc1_ < 0)
   {
      _loc1_ += 6.283185307179586;
   }
   return _loc1_;
}
var blnFinishingRide = false;
var finFrames = 0;
this.onEnterFrame = function()
{
   game.ProcessFrame();
   fps++;
   var _loc2_;
   if(!game.RaceFinished)
   {
      _loc2_ = 10 + Math.floor(car.Physics.turnAngle * -280 / 3.141592653589793);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      if(_loc2_ > 19)
      {
         _loc2_ = 19;
      }
      if(_loc2_ != ui.mcWheel._currentframe)
      {
         ui.mcWheel.gotoAndStop(_loc2_);
      }
   }
   else
   {
      ui.mcWheel.gotoAndStop(10);
   }
   if(blnFinishingRide && !this.game.pause)
   {
      finFrames++;
      if(finFrames == 200)
      {
         mcCoverAnim.play();
      }
      if(finFrames > 240)
      {
         this.envEnd();
      }
   }
};
stop();
var objKey = new Object();
Key.addListener(objKey);
objKey.onKeyDown = function()
{
   if(Key.getCode() == 32 && tricksCount > 0)
   {
      switch(UIName)
      {
         case "SnakeOiler":
            processBlades();
            break;
         case "Taejo":
            processCarJump();
            break;
         case "SpeedRacerGP":
            processCarJump();
            break;
         case "CannonballTaylor":
            processHook();
      }
      ui.tricks = tricksCount;
   }
};
var hookedCar;
var hook;
var hookStartX = 0;
var hookStartY = 0;
var hookState = 0;
