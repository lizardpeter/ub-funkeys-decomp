function usePowerUp()
{
   getCurrentPowerUp();
   switch(currentPowerUp)
   {
      case "spare":
         numSpare = 10;
         MC_text.gotoAndPlay("spareOFF");
         MC_bugCar.gotoAndStop("tire");
         MC_bugCar.MC_light.gotoAndPlay(1);
         break;
      case "oil":
         MC_oilpuddle._x = MC_bugCar._x;
         MC_oilpuddle._y = MC_bugCar._y;
         MC_oilpuddle.play();
         MC_oilpuddle._rotation = MC_bugCar._rotation;
         MC_text.gotoAndPlay("oilOFF");
         SamStopTimer = null;
         SamStopTimer = new MyTimer();
         YoCar.stopMe();
         Car.MC_Car.MC_yosemiteCar.MC_car.gotoAndPlay("spin");
         break;
      case "smoke":
         howMuchSmoke -= 1;
         SamStopTimer = null;
         SamStopTimer = new MyTimer();
         YoCar.stopMe();
         Car.MC_Car.MC_yosemiteCar.MC_car.gotoAndPlay("spin");
         MC_bugCar.MC_smoke.gotoAndPlay(2);
         MC_text.gotoAndPlay("smokeOFF");
      default:
         return;
   }
}
function hitSpare()
{
   var _loc1_ = this;
   _loc1_.pointsSound = new Sound(sndController);
   _loc1_.pointsSound.attachSound("pick_up_bonus");
   _loc1_.pointsSound.start();
   MC_spare.gotoAndPlay("Off");
   addPoints(150);
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function hitSmoke()
{
   var _loc1_ = this;
   howMuchSmoke += 1;
   _loc1_.pointsSound = new Sound(sndController);
   _loc1_.pointsSound.attachSound("pick_up_bonus");
   _loc1_.pointsSound.start();
   MC_smoke.gotoAndPlay("Off");
   addPoints(35);
   powerUps.push("smoke");
   currentPowerUp = "smoke";
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function hitOil()
{
   MC_bugCar.newSpeed = 15;
   pointsSound = new Sound(sndController);
   pointsSound.attachSound("pick_up_bonus");
   pointsSound.start();
   MC_oil.gotoAndPlay("Off");
   addPoints(35);
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function nextPowerUp()
{
   var _loc1_;
   if(powerUps.length == 0)
   {
      currentPowerUp = "none";
      MC_text.gotoAndStop("none");
   }
   else
   {
      _loc1_ = powerUps[powerUps.length - 1];
      MC_text.gotoAndPlay(_loc1_ + "ON");
   }
}
function getCurrentPowerUp()
{
   currentPowerUp = powerUps.pop();
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function hidePowerUps()
{
   MC_oil._y = -1000;
   MC_smoke._y = -1100;
   MC_spare._y = -1200;
}
function putPowerUps()
{
   hidePowerUps();
   var _loc1_ = random(numLevel + 4);
   switch(_loc1_)
   {
      case 0:
         showOil();
         break;
      case 1:
         showSmoke();
         break;
      case 2:
         showSpare();
      default:
         return;
   }
}
function showOil()
{
   var _loc1_ = getPoint();
   MC_oil._x = _loc1_.x;
   MC_oil._y = _loc1_.y;
}
function showSmoke()
{
   var _loc1_ = getPoint();
   MC_smoke._x = _loc1_.x;
   MC_smoke._y = _loc1_.y;
}
function showSpare()
{
   var _loc1_ = getPoint();
   MC_spare._x = _loc1_.x;
   MC_spare._y = _loc1_.y;
}
