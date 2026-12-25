function startGame()
{
   game_mc.secondsHand_mc._rotation = 6;
   gameTimeOut = setTimeout(this,"gameOver",gameTime * 1000,false);
   startTime = getTimer();
   loadCar();
}
function loadUB()
{
   funky_mc = game_mc.gameField_mc.attachMovie("funky_mc","funky",funkyDepth);
   funky_mc.stop();
   funky_mc._x = 100;
   funky_mc._y = 260;
}
function loadCar()
{
   var _loc1_ = new Array(0,1,2);
   var _loc2_ = random(_loc1_.length);
   addCar(_loc1_[_loc2_]);
   _loc1_.splice(_loc2_,1);
   if(random(3) == 1)
   {
      _loc2_ = random(_loc1_.length);
      addCar(_loc1_[_loc2_]);
   }
}
function addCar(__line)
{
   var _loc3_ = random(carsFreeArray.length);
   var _loc4_ = carsFreeArray[_loc3_];
   carsFreeArray.splice(_loc3_,1);
   var _loc5_ = random(23);
   var _loc2_ = game_mc.gameField_mc.createEmptyMovieClip("car_" + carNum,carDepth++);
   _loc2_._x = 0 + __line * 75 + _loc5_;
   _loc2_._y = -80;
   _loc2_.attachMovie("cars_mc","car",1);
   _loc2_.car.gotoAndStop(_loc4_);
   carsArray.push(_loc2_);
   carsUsedArray.push(_loc4_);
   if(carsUsedArray.length == 4)
   {
      carsFreeArray = carsUsedArray.splice(0);
   }
   carNum++;
   this["car" + (random(3) + 1) + "_sfx"].start();
}
function checkCollision(carTemp)
{
   var _loc1_ = carTemp._x + carLeftBorder - (funky_mc._x + funkyLeftBorder);
   if(Math.abs(funky_mc._y - carTemp._y) <= 23)
   {
      if(Math.abs(_loc1_) < funkyHalfWidth + carHalfWidth)
      {
         gameOver(true);
      }
   }
}
function gameOver(flag)
{
   CLogger.trace("Peril::gameOver: " + flag);
   clearTimeout(gameTimeOut);
   this.onEnterFrame = null;
   var _loc3_;
   var _loc2_;
   if(flag)
   {
      _loc3_ = game_mc.attachMovie("UBGetHit_mc","UBGetHit_mc",funkyDepth++);
      _loc3_._x = 150;
      _loc3_._y = 180;
      _loc2_ = new Sound(this.sfxController_mc);
      _loc2_.attachSound("wham_id");
      _loc2_.start();
      game_mc.status_txt.text = "YOU LOSE";
   }
   else
   {
      game_mc.status_txt.text = "YOU WON!";
   }
   CLogger.trace("Peril::gameOver: " + this + " " + this._parent + " " + this._parent.gameOver);
   this._parent.gameOver(flag);
}
stop();
var firstTimeLeft = true;
var firstTimeRight = true;
var funkeySpeed = 5;
var maxLeft = 25;
var maxRight = 180;
var funky_mc;
var funkyDepth = 100;
var funkyHalfWidth = 18;
var funkyHalfHeight = 35;
var funkyLeftBorder = 20;
var carNum = 1;
var carDepth = 1;
var carSpeed = 10;
var carHalfWidth = 24;
var carLeftBorder = 36;
var lineWidth = 75;
var carsArray = new Array();
var carsUsedArray = new Array();
var carsFreeArray = new Array(1,2,3,4);
var carsAppearInterval = 210;
var gameTimeOut;
var gameTime = 15;
var RotationAngle = 360 / gameTime / 100;
var startTime;
this.createEmptyMovieClip("sfxController_mc",this.getNextHighestDepth());
var car1_sfx = new Sound(this.sfxController_mc);
car1_sfx.attachSound("car1_id");
var car2_sfx = new Sound(this.sfxController_mc);
car2_sfx.attachSound("car2_id");
var car3_sfx = new Sound(this.sfxController_mc);
car3_sfx.attachSound("car3_id");
var jump_sfx = new Sound(this.sfxController_mc);
jump_sfx.attachSound("jump_id");
loadUB();
this.onEnterFrame = function()
{
   var _loc2_;
   var _loc1_;
   if(startTime != null)
   {
      _loc2_ = RotationAngle * Math.round((getTimer() - startTime) / 10);
      game_mc.secondsHand_mc._rotation = _loc2_ <= 360 ? _loc2_ : 0;
      game_mc.shadow_mc.gotoAndStop(_loc2_ <= 360 ? Math.round(_loc2_) : 360);
      _loc1_ = carsArray.length - 1;
      while(_loc1_ >= 0)
      {
         carsArray[_loc1_]._y += carSpeed;
         checkCollision(carsArray[_loc1_]);
         if(_loc1_ == carsArray.length - 1 && carsArray[_loc1_]._y > carsAppearInterval)
         {
            loadCar();
         }
         if(carsArray[_loc1_]._y > 360)
         {
            carsArray[_loc1_].removeMovieClip();
            carsArray.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ - 1;
      }
   }
   if(funky_mc._currentframe == 1 || funky_mc._currentframe == 9)
   {
      funckyDirection = "";
   }
   if(funckyDirection == "left")
   {
      funky_mc._x -= funkeySpeed;
   }
   else if(funckyDirection == "right")
   {
      funky_mc._x += funkeySpeed;
   }
   if(Key.isDown(37))
   {
      if(funky_mc._x <= maxLeft)
      {
         return undefined;
      }
      if(funky_mc._currentframe == 1 || funky_mc._currentframe == 9)
      {
         funckyDirection = "left";
         funky_mc.gotoAndPlay("left");
         jump_sfx.start();
      }
   }
   if(Key.isDown(39))
   {
      if(funky_mc._x >= maxRight)
      {
         return undefined;
      }
      if(funky_mc._currentframe == 1 || funky_mc._currentframe == 9)
      {
         funckyDirection = "right";
         funky_mc.gotoAndPlay("right");
         jump_sfx.start();
      }
   }
};
setTimeout(this,"startGame",2000);
