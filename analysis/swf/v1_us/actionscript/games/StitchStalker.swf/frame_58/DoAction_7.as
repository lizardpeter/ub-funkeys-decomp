function usePowerUp()
{
   getCurrentPowerUp();
   var _loc0_;
   var _loc2_;
   if(!(typeof (_loc0_ = currentPowerUp) != typeof (_loc2_ = "spare") ? false : _loc0_ == _loc2_))
   {
      if(!(typeof _loc0_ != typeof (_loc2_ = "oil") ? false : _loc0_ == _loc2_))
      {
         if(typeof _loc0_ != typeof (_loc2_ = "smoke") ? false : _loc0_ == _loc2_)
         {
            howMuchSmoke -= 1;
            SamStopTimer = null;
            SamStopTimer = new MyTimer();
            YoCar.stopMe();
            Car.MC_Car.MC_yosemiteCar.MC_car.gotoAndPlay("spin");
            MC_bugCar.MC_smoke.gotoAndPlay(2);
            MC_text.gotoAndPlay("smokeOFF");
         }
      }
      else
      {
         MC_oilpuddle._x = MC_bugCar._x;
         MC_oilpuddle._y = MC_bugCar._y;
         MC_oilpuddle.play();
         MC_oilpuddle._rotation = MC_bugCar._rotation;
         MC_text.gotoAndPlay("oilOFF");
         SamStopTimer = null;
         SamStopTimer = new MyTimer();
         YoCar.stopMe();
         Car.MC_Car.MC_yosemiteCar.MC_car.gotoAndPlay("spin");
      }
   }
   else
   {
      numSpare = 10;
      MC_text.gotoAndPlay("spareOFF");
      MC_bugCar.gotoAndStop("tire");
      MC_bugCar.MC_light.gotoAndPlay(1);
   }
}
function hitSpare()
{
   pointsSound.start();
   MC_spare.gotoAndPlay("Off");
   addPoints(150);
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function hitSmoke()
{
   howMuchSmoke += 1;
   pointsSound.start();
   MC_smoke.gotoAndPlay("Off");
   addPoints(35);
   powerUps.push("smoke");
   currentPowerUp = "smoke";
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function hitOil()
{
   MC_bugCar.newSpeed = 15;
   pointsSound.start();
   MC_oil.gotoAndPlay("Off");
   addPoints(35);
   MC_text.gotoAndPlay(currentPowerUp + "ON");
}
function nextPowerUp()
{
   if(powerUps.length == 0)
   {
      currentPowerUp = "none";
      MC_text.gotoAndStop("none");
      return undefined;
   }
   var p = powerUps[powerUps.length - 1];
   MC_text.gotoAndPlay(p + "ON");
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
   var t = random(numLevel + 4);
   var _loc0_;
   var _loc2_;
   if(!(typeof (_loc0_ = t) != typeof (_loc2_ = 0) ? false : _loc0_ == _loc2_))
   {
      if(!(typeof _loc0_ != typeof (_loc2_ = 1) ? false : _loc0_ == _loc2_))
      {
         if(typeof _loc0_ != typeof (_loc2_ = 2) ? false : _loc0_ == _loc2_)
         {
            showSpare();
         }
      }
      else
      {
         showSmoke();
      }
   }
   else
   {
      showOil();
   }
}
function showOil()
{
   var point = getPoint();
   MC_oil._x = point.x;
   MC_oil._y = point.y;
}
function showSmoke()
{
   var point = getPoint();
   MC_smoke._x = point.x;
   MC_smoke._y = point.y;
}
function showSpare()
{
   var point = getPoint();
   MC_spare._x = point.x;
   MC_spare._y = point.y;
}
