function startGame()
{
   numLevel = 1;
   setupLevel();
   MC_text.gotoAndStop("None");
   gameTimer = new MyTimer();
}
function hideRoadBlocks()
{
   MC_road.hideTop();
   MC_road.hideBottom();
   MC_road.hideLeft();
   MC_road.hideRight();
   MC_bg.hideTop();
   MC_bg.hideBottom();
   MC_bg.hideLeft();
   MC_bg.hideRight();
}
function showPopUp()
{
   if(numLevel > 5)
   {
      MC_interface.MC_instructions.gotoAndPlay("leaving");
   }
   else
   {
      MC_interface.MC_instructions.gotoAndPlay("Round0" + numLevel + "Start");
   }
}
function setupLevel()
{
   MC_bugCar.newSpeed = 7;
   decodeLevel(numLevel);
   if(numLives == 0)
   {
      _parent.gameOver(numScore);
   }
   if(numLives == 2)
   {
      MC_interface.life3._alpha = 0;
   }
   else if(numLives == 1)
   {
      MC_interface.life2._alpha = 0;
   }
   else if(numLives == 0)
   {
      MC_interface.life1._alpha = 0;
   }
   YoCar.removeMe();
   powerUps = new Array();
   howMuchSmoke = 0;
   numSpare = 0;
   useSpare = false;
   MC_Daffy.gotoAndStop("LEVEL " + numLevel);
   MC_bugCar._x = bugsStartX[numLevel - 1];
   MC_bugCar._y = bugsStartY[numLevel - 1];
   MC_bugCar.speed = 0;
   startX = levelStartX[numLevel - 1];
   startY = levelStartY[numLevel - 1];
   oldX = levelOldX[numLevel - 1];
   oldY = levelOldY[numLevel - 1];
   changeRoadBlock(levelStartBlock[numLevel - 1]);
   if(numLevel == 1)
   {
      MC_road.showRight();
      MC_bg.showRight();
   }
   strLevel = "0" + numLevel;
   strLives = "0" + numLives;
   MC_text.gotoAndStop("None");
   playPopUpSound();
}
function doGameOver()
{
   _parent.gameOver(numScore);
   trace("gameOver");
}
function setLeavingVegas()
{
   trace("LEAVING VEGA");
   numSpare = 0;
   useSpare = false;
   MC_Daffy._x = 1000;
   strLevel = "0" + numLevel;
   strLives = "0" + numLives;
   if(numLives == 0)
   {
      _parent.setScore(numScore);
      _parent.gameOver(numScore);
   }
   switch(numLives)
   {
      case "3":
         null;
         break;
      case "2":
         MC_interface.life3._alpha = 0;
         break;
      case "1":
         MC_interface.life2._alpha = 0;
         break;
      case "0":
         MC_interface.life1._alpha = 0;
         break;
   }
   MC_text.gotoAndStop("None");
   playPopUpSound();
   trace(numLevel);
   YoCar = new Yosemite(samX[numLevel - 1], samY[numLevel - 1]);
   oldBlock = levelStartBlock[numLevel - 1];
   nextScreen();
   StartLeveltimer = null;
}
function leavingVegas()
{
   bln_play = true;
   playGameSound();
}
function startLevel()
{
   StartLeveltimer = new MyTimer();
   MC_Daffy.MC_car.gotoAndPlay(75);
   blnBadStopped = false;
   bln_play = true;
   playGameSound();
}
function showSkidMark(angle, x, y, turn)
{
   attachMovie("MC_SkidMark", "mark" + skidDepth, skidDepth);
   eval("mark" + skidDepth)._x = x;
   eval("mark" + skidDepth)._y = y;
   eval("mark" + skidDepth)._rotation = angle;
   skidDepth++;
   MC_bugCar.MC_Car.gotoAndStop("off");
}
function removeSkidMarks()
{
   for(var i = 1; i <= skidDepth; i++)
   {
      eval("mark" + i).removeMovieClip();
   }
   skidDepth = 1;
}
function outOfRoad(obj)
{
   var t;
   for(t = 1; t < 5; t++)
   {
      with(MC_bugCar)
      {
         var point = new Object();
         point.x = eval("MC_hit" + t)._x;
         point.y = eval("MC_hit" + t)._y;
         localToGlobal(point);
      }
      if(MC_Mud.hitTest(point.x, point.y, true))
      {
         hitMud(t);
      }
      if(MC_road.hitTest(point.x, point.y, true))
      {
         return true;
      }
   }
   if(MC_pothole.hitTest(MC_bugCar._x, MC_bugCar._y, false))
   {
      hitPothole();
   }
   if(MC_puddle.hitTest(MC_bugCar._x, MC_bugCar._y, false))
   {
      hitPuddle();
   }
   if(MC_oil.hitTest(MC_bugCar._x, MC_bugCar._y, false) && MC_oil._currentframe == 1)
   {
      hitOil();
   }
   if(MC_smoke.hitTest(MC_bugCar._x, MC_bugCar._y, false) && MC_smoke._currentframe == 1)
   {
      hitSmoke();
   }
   if(MC_spare.hitTest(MC_bugCar._x, MC_bugCar._y, false) && MC_spare._currentframe == 1)
   {
      hitSpare();
   }
}
function hitPothole()
{
   useSpare = true;
   MC_pothole.play();
   if(numSpare > 0)
   {
      return;
   }
   MC_bugCar.newSpeed = 2;
}
function stopRunning()
{
   if(ImDown)
   {
      MC_bugCar.MC_Car.goCar.goAgain.play();
   }
   else
   {
      MC_bugCar.MC_Car.goCar.goAgain.gotoAndStop(1);
   }
}
function hitPuddle()
{
   useSpare = true;
   MC_puddle.play();
   MC_bugCar._y += 1 - random(3);
   MC_bugCar._x += 1 - random(3);
}
function hitMud(num)
{
   useSpare = true;
   MC_mud.play();
   if(numSpare > 0)
   {
      return;
   }
   MC_bugCar.newSpeed = 5;
}
function checkBounds()
{
   var _loc2_ = MC_bugCar._x;
   var _loc1_ = MC_bugCar._y;
   if(StartLeveltimer.getCurrentTime() > 15 - numLevel)
   {
      YoCar = new Yosemite(samX[numLevel - 1], samY[numLevel - 1]);
      oldBlock = levelStartBlock[numLevel - 1];
      nextScreen();
      StartLeveltimer = null;
   }
   if(_loc2_ > 800)
   {
      StartX++;
      MC_bugCar._x = 0;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
   if(_loc2_ < 0)
   {
      StartX--;
      MC_bugCar._x = 800;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
   if(_loc1_ > 600)
   {
      StartY++;
      MC_bugCar._y = 0;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
   if(_loc1_ < 0)
   {
      StartY--;
      MC_bugCar._y = 600;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
}
function changeRoadBlock()
{
   if(useSpare)
   {
      numSpare = 0;
      useSpare = false;
   }
   putObstacle();
   putPowerUps();
   hideRoadBlocks();
   removeSkidMarks();
   if(startY < 0)
   {
      frame = 12;
      frame1 = 1;
   }
   else
   {
      frame = arrMatrix[startY][startX];
      frame1 = arrMatrixBg[startY][startX];
   }
   MC_bg.gotoAndStop(frame1);
   MC_road.gotoAndStop(frame + 1);
   MC_oilpuddle._x = -1000;
   MC_legend.MC_map._x = 0 - ((startX + 1) * 18.8 - 9.4);
   MC_legend.MC_map._y = 0 - ((startY + 1) * 18.8 - 9.4);
   if(YoCar.y == startY && YoCar.x == startX)
   {
      YoCar.showMe();
   }
   else
   {
      YoCar.hideMe();
   }
   MC_Daffy.changeRoadBlock();
}
function showLegend(x, y)
{
   var _loc3_ = y;
   updateStealthMeter(x, _loc3_);
   checkSamTimer();
   checkEndLevel(x, _loc3_);
   var _loc1_ = 18.8;
   var _loc2_ = _loc1_ / 2;
   var dX = (x - 400) / _loc1_;
   var dY = (_loc3_ - 300) / _loc1_;
   MC_legend.MC_bugMark._x = (x - 400) / 40;
   MC_legend.MC_bugMark._y = (_loc3_ - 300) / 40;
   if(numLevel != 5)
   {
      MC_legend.MC_daffyMark._visible = true;
      MC_legend.MC_daffyMark._x = MC_legend.MC_map._x + MC_Daffy.x * _loc1_ + _loc2_;
      MC_legend.MC_daffyMark._y = MC_legend.MC_map._y + MC_Daffy.y * _loc1_ + _loc2_;
   }
   else
   {
      MC_legend.MC_daffyMark._visible = false;
   }
   MC_legend.MC_yoMark._x = MC_legend.MC_map._x + YoCar.x * _loc1_ + _loc2_;
   MC_legend.MC_yoMark._y = MC_legend.MC_map._y + YoCar.y * _loc1_ + _loc2_;
}
function checkEndLevel(x, y)
{
   if(!bln_play)
   {
      return;
   }
   if(MC_Daffy.MC_parking.hitTest(MC_bugCar._x, MC_bugCar._y, true) && MC_Daffy._visible)
   {
      bln_play = false;
      endLevel();
   }
   if(MC_bugCar._y < 100 && numLevel >= 5 && frame1 == 1)
   {
      bln_play = false;
      endLevel();
   }
}
function endGame()
{
   gotoAndStop("gameOver");
}
function endLevel()
{
   YoCar.stopMe();
   currentPowerUp = "none";
   addPoints(1000 * numLevel);
   numLevel++;
   showPopUp();
}
function updateStealthMeter(x, y)
{
   if(MC_Daffy._visible)
   {
      var DaffyPoint = MC_Daffy.getPos();
      var dx = x - DaffyPoint.x;
      _loc3_ = y - DaffyPoint.y;
      _loc1_ = Math.floor(Math.sqrt(dx * dx + _loc3_ * _loc3_));
      checkLoose(_loc1_, "daffy");
      MC_interface.MC_SteathMeter.setPos(-200 + (_loc1_ - 30) / 2);
      return;
   }
   else
   {
      MC_interface.MC_SteathMeter.MC_slider._y = 0;
   }
   if(Car._visible)
   {
      _loc2_ = Car.getPos();
      var dx = x - _loc2_.x;
      _loc3_ = y - _loc2_.y;
      var samDistance = Math.floor(Math.sqrt(dx * dx + _loc3_ * _loc3_));
      checkLoose(samDistance, "sam");
      MC_interface.MC_SteathMeter.setPos(200 - (samDistance - 30) / 2);
   }
   else
   {
      MC_interface.MC_SteathMeter.MC_slider._y = 0;
   }
}
function moveToRoad()
{
   var x = MC_bugCar._x;
   var _loc3_ = MC_bugCar._y;
   var _loc1_ = MC_bugCar.getBounds(this);
   var _loc2_ = false;
   x = MC_bugCar._x;
   _loc3_ = MC_bugCar._y;
   _loc1_ = MC_bugCar.getBounds(this);
   _loc2_ = false;
   trace("x :" + x + " y: " + _loc3_);
   trace(_loc1_.xMax);
   trace(_loc1_.yMax);
   trace("GETTING BACK ON ROAD");
   if(MC_road.hitTest(_loc1_.xMax, _loc3_, true))
   {
      MC_bugCar._x--;
      _loc2_ = true;
   }
   if(MC_road.hitTest(_loc1_.xMin, _loc3_, true))
   {
      MC_bugCar._x++;
      _loc2_ = true;
   }
   if(MC_road.hitTest(x, _loc1_.yMax, true))
   {
      MC_bugCar._y--;
      _loc2_ = true;
   }
   if(MC_road.hitTest(x, _loc1_.yMin, true))
   {
      MC_bugCar._y++;
      _loc2_ = true;
   }
   if(MC_road.hitTest(_loc1_.xMax, _loc1_.yMax, true))
   {
      MC_bugCar._x--;
      _loc2_ = true;
   }
   if(MC_road.hitTest(_loc1_.xMax, _loc1_.yMin, true))
   {
      MC_bugCar._x--;
      _loc2_ = true;
   }
   if(MC_road.hitTest(_loc1_.xMin, _loc1_.yMax, true))
   {
      MC_bugCar._x++;
      _loc2_ = true;
   }
   if(MC_road.hitTest(_loc1_.xMin, _loc1_.yMin, true))
   {
      MC_bugCar._x++;
      _loc2_ = true;
   }
}
function checkLoose(distance, car)
{
   if(!bln_play)
   {
      return;
   }
   if(distance < 200)
   {
      if(car == "daffy")
      {
         currentPowerUp = "none";
         bln_play = false;
         YoCar.stopMe();
         MC_daffy.MC_Car.stop();
         blnBadStopped = true;
         numLives--;
         MC_interface.MC_instructions.gotoAndPlay("DaffyGetsAway");
      }
      else if(distance < 50)
      {
         currentPowerUp = "none";
         bln_play = false;
         YoCar.stopMe();
         MC_daffy.MC_Car.stop();
         blnBadStopped = true;
         numLives--;
         MC_interface.MC_instructions.gotoAndPlay("CaughtbySam");
      }
   }
}
function hideObstacles()
{
   MC_puddle._x = -1000;
   MC_mud._x = -1100;
   MC_pothole._x = -1200;
}
function putObstacle()
{
   hideObstacles();
   var _loc1_ = random(9 - numLevel);
   switch(_loc1_)
   {
      case 0:
         showPuddle();
         return;
      case 1:
         showMud();
         return;
      case 2:
         showPothole();
         return;
   }
}
function showPuddle()
{
   numObsLoops++;
   var _loc1_ = getPoint();
   MC_puddle._x = _loc1_.x;
   MC_puddle._y = _loc1_.y;
   MC_puddle._rotation = random(360);
}
function showMud()
{
   numObsLoops++;
   var _loc1_ = getPoint();
   MC_mud._x = _loc1_.x;
   MC_mud._y = _loc1_.y;
   MC_mud._rotation = random(360);
}
function showPothole()
{
   numObsLoops++;
   var _loc1_ = getPoint();
   MC_pothole._x = _loc1_.x;
   MC_pothole._y = _loc1_.y;
   MC_pothole._rotation = random(360);
}
function getPoint()
{
   var ways = getBlockWays(arrMatrix[startY][startX]);
   var _loc2_ = random(4);
   if(ways[_loc2_])
   {
      switch(_loc2_)
      {
         case 0:
            var x = random(10) + 400;
            _loc3_ = 320 - random(20);
            break;
         case 1:
            var x = 420 - random(20);
            _loc3_ = random(80) + 70;
            break;
         case 2:
            var x = random(15) + 400;
            _loc3_ = 320 - random(20);
            break;
         case 3:
            var x = 420 - random(20);
            _loc3_ = random(135) + 300;
            break;
      }
   }
   var _loc1_ = new Object();
   _loc1_.x = x;
   _loc1_.y = _loc3_;
   return _loc1_;
}
stop();
arrMatrix = [[0, 0, 0, 6, 5, 7, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0], [6, 7, 6, 8, 9, 4, 5, 10, 10, 7, 0, 0, 0, 0, 11, 0, 0, 0, 0], [2, 1, 8, 6, 5, 7, 11, 6, 10, 3, 0, 0, 0, 6, 8, 0, 0, 0, 0], [2, 4, 5, 3, 11, 11, 9, 1, 5, 8, 6, 5, 5, 8, 6, 5, 7, 0, 0], [9, 10, 4, 1, 8, 11, 0, 2, 3, 6, 8, 2, 4, 5, 3, 11, 11, 0, 0], [0, 0, 0, 9, 10, 3, 0, 11, 2, 1, 5, 1, 7, 9, 1, 8, 11, 0, 0], [0, 0, 0, 0, 0, 9, 7, 9, 1, 4, 1, 1, 3, 0, 9, 10, 3, 0, 0], [0, 0, 0, 6, 5, 7, 9, 5, 3, 6, 8, 2, 3, 0, 6, 5, 1, 7, 0], [0, 0, 0, 11, 11, 2, 5, 4, 1, 8, 6, 4, 1, 7, 9, 1, 3, 11, 0], [0, 0, 0, 11, 9, 1, 4, 10, 8, 0, 2, 10, 8, 11, 6, 8, 2, 3, 0], [0, 0, 0, 9, 10, 8, 0, 0, 0, 0, 9, 10, 10, 4, 8, 6, 4, 1, 7], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 10, 8, 11], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 10, 10, 8]];
arrMatrixBg = [[0, 0, 0, 29, 27, 26, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0], [35, 34, 31, 30, 38, 25, 24, 23, 22, 21, 0, 0, 0, 0, 6, 0, 0, 0, 0], [36, 33, 32, 45, 46, 49, 86, 87, 88, 20, 0, 0, 0, 8, 7, 0, 0, 0, 0], [37, 42, 41, 44, 47, 50, 85, 84, 18, 19, 12, 11, 10, 9, 109, 110, 111, 0, 0], [38, 39, 40, 43, 48, 51, 0, 83, 17, 14, 13, 93, 106, 107, 108, 119, 112, 0, 0], [0, 0, 0, 52, 53, 54, 0, 82, 16, 15, 90, 94, 105, 120, 117, 118, 113, 0, 0], [0, 0, 0, 0, 0, 55, 56, 81, 80, 89, 91, 95, 104, 0, 116, 115, 114, 0, 0], [0, 0, 0, 64, 63, 62, 57, 58, 79, 78, 92, 96, 103, 0, 141, 140, 121, 122, 0], [0, 0, 0, 65, 72, 61, 60, 59, 76, 77, 98, 97, 102, 148, 142, 139, 138, 123, 0], [0, 0, 0, 66, 71, 70, 73, 74, 75, 0, 99, 100, 101, 147, 144, 143, 137, 124, 0], [0, 0, 0, 67, 68, 69, 0, 0, 0, 0, 151, 150, 149, 146, 145, 135, 136, 125, 126], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 132, 133, 134, 127], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 131, 130, 129, 128]];
var numScore = 0;
var numSpare;
var useSpare;
var skidDepth = 1;
var numLevel = 3;
var numLives = 3;
var arrPathItems = new Array("Left", "Up", "Right", "Down");
var bugsStartX = [430, 240, 480, 585, 240];
var bugsStartY = [310, 270, 257, 310, 280];
var bugsStartA = [-90, 90, 180, -90, 90];
var levelStartX = [4, 7, 13, 15, 4];
var levelStartY = [5, 1, 9, 6, 10];
var levelOldX = [5, 6, 13, 16, 3];
var levelOldY = [5, 1, 8, 6, 10];
var samX = [4, 7, 13, 15, 4];
var samY = [5, 1, 9, 6, 10];
var levelStartBlock = ["Right", "Left", "Up", "Right", "Left"];
howMuchSmoke = 0;
startGame();
