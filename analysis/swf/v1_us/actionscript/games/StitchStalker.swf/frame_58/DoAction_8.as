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
   if(5 < numLevel)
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
      gotoAndStop("gameOver");
      return undefined;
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
function setLeavingVegas()
{
   MC_bugCar.newSpeed = 7;
   decodeLevel(numLevel);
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
   MC_Daffy._x = -1000;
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
function leavingVegas()
{
   bln_play = true;
   playGameSound();
   StartLeveltimer = new MyTimer();
   blnBadStopped = false;
   bln_play = true;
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
   attachMovie("MC_SkidMark","mark" + skidDepth,skidDepth);
   eval("mark" + skidDepth)._x = x;
   eval("mark" + skidDepth)._y = y;
   eval("mark" + skidDepth)._rotation = angle;
   skidDepth++;
   MC_bugCar.MC_Car.gotoAndStop("off");
}
function removeSkidMarks()
{
   var i = 1;
   while(skidDepth >= i)
   {
      eval("mark" + i).removeMovieClip();
      i++;
   }
   skidDepth = 1;
}
function outOfRoad(obj)
{
   var t;
   t = 1;
   while(t < 5)
   {
      with(MC_bugCar)
      {
         var point = new Object();
         point.x = eval("MC_hit" + t)._x;
         point.y = eval("MC_hit" + t)._y;
         localToGlobal(point);
      }
      if(MC_Mud.hitTest(point.x,point.y,true))
      {
         hitMud(t);
      }
      if(MC_road.hitTest(point.x,point.y,true))
      {
         return true;
      }
      hitting == 0;
      t++;
   }
   if(MC_pothole.hitTest(MC_bugCar._x,MC_bugCar._y,false))
   {
      hitPothole();
   }
   if(MC_puddle.hitTest(MC_bugCar._x,MC_bugCar._y,false))
   {
      hitPuddle();
   }
   if(MC_oil.hitTest(MC_bugCar._x,MC_bugCar._y,false) && MC_oil._currentframe == 1)
   {
      hitOil();
   }
   if(MC_smoke.hitTest(MC_bugCar._x,MC_bugCar._y,false) && MC_smoke._currentframe == 1)
   {
      hitSmoke();
   }
   if(MC_spare.hitTest(MC_bugCar._x,MC_bugCar._y,false) && MC_spare._currentframe == 1)
   {
      hitSpare();
   }
}
function hitPothole()
{
   useSpare = true;
   MC_pothole.play();
   if(0 < numSpare)
   {
      return undefined;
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
   if(0 < numSpare)
   {
      return undefined;
   }
   MC_bugCar.newSpeed = 5;
}
function checkBounds()
{
   var x = MC_bugCar._x;
   var y = MC_bugCar._y;
   trace(StartLeveltimer.getCurrentTime());
   if(15 - numLevel < StartLeveltimer.getCurrentTime() || YoCar == null && numLevel == 5)
   {
      YoCar = new Yosemite(samX[numLevel - 1],samY[numLevel - 1]);
      oldBlock = levelStartBlock[numLevel - 1];
      nextScreen();
      StartLeveltimer = null;
   }
   if(800 < x)
   {
      if(hitting == 3)
      {
         MC_bugCar._y -= 30;
      }
      else if(hitting == 4)
      {
         MC_bugCar._y += 30;
         trace(MC_bugCar._y);
         trace("don\'t move up");
      }
      StartX++;
      MC_bugCar._x = 0;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
   if(x < 0)
   {
      if(hitting == 3)
      {
         MC_bugCar._y -= 30;
         trace("don\'t move down");
      }
      else if(hitting == 4)
      {
         MC_bugCar._y += 30;
         trace(MC_bugCar._y);
         trace("don\'t move up");
      }
      StartX--;
      MC_bugCar._x = 800;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
   }
   if(600 < y)
   {
      StartY++;
      MC_bugCar._y = 0;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
      if(hitting == 1 || hitting == 2)
      {
         MC_bugCar._x = MC_bugCar._x;
         trace("don\'t move left or right");
      }
   }
   if(y < 0)
   {
      StartY--;
      MC_bugCar._y = 600;
      changeRoadBlock();
      MC_bugCar.newSpeed = 10;
      if(hitting == 1 || hitting == 2)
      {
         MC_bugCar._x = MC_bugCar._x;
         trace("don\'t move left or right");
      }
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
      trace("out of matrix");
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
   MC_legend.MC_map._x = - ((startX + 1) * 18.8 - 9.4);
   MC_legend.MC_map._y = - ((startY + 1) * 18.8 - 9.4);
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
   updateStealthMeter(x,y);
   checkSamTimer();
   checkEndLevel(x,y);
   var old18 = 18.8;
   var old9 = old18 / 2;
   var dX = (x - 400) / old18;
   var dY = (y - 300) / old18;
   MC_legend.MC_bugMark._x = (x - 400) / 40;
   MC_legend.MC_bugMark._y = (y - 300) / 40;
   MC_legend.MC_daffyMark._x = MC_legend.MC_map._x + MC_Daffy.x * old18 + old9;
   MC_legend.MC_daffyMark._y = MC_legend.MC_map._y + MC_Daffy.y * old18 + old9;
   MC_legend.MC_yoMark._x = MC_legend.MC_map._x + YoCar.x * old18 + old9;
   MC_legend.MC_yoMark._y = MC_legend.MC_map._y + YoCar.y * old18 + old9;
}
function checkEndLevel(x, y)
{
   if(!bln_play)
   {
      return undefined;
   }
   if(MC_Daffy.MC_parking.hitTest(MC_bugCar._x,MC_bugCar._y,true) && MC_Daffy._visible)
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
      var dy = y - DaffyPoint.y;
      var daffyDistance = Math.floor(Math.sqrt(dx * dx + dy * dy));
      checkLoose(daffyDistance,"daffy");
      MC_interface.MC_SteathMeter.setPos(-200 + (daffyDistance - 30) / 2);
      return undefined;
   }
   MC_interface.MC_SteathMeter.MC_slider._y = 0;
   if(Car._visible)
   {
      var SamPoint = Car.getPos();
      var dx = x - SamPoint.x;
      var dy = y - SamPoint.y;
      var samDistance = Math.floor(Math.sqrt(dx * dx + dy * dy));
      checkLoose(samDistance,"sam");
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
   var y = MC_bugCar._y;
   var bounds = MC_bugCar.getBounds(this);
   var busted = false;
   x = MC_bugCar._x;
   y = MC_bugCar._y;
   bounds = MC_bugCar.getBounds(this);
   busted = false;
   if(MC_road.hitTest(bounds.xMax,y,true))
   {
      hitting = 1;
      MC_bugCar._x--;
      busted = true;
   }
   if(MC_road.hitTest(bounds.xMin,y,true))
   {
      hitting = 2;
      MC_bugCar._x++;
      busted = true;
   }
   if(MC_road.hitTest(x,bounds.yMax,true))
   {
      hitting = 3;
      MC_bugCar._y--;
      busted = true;
   }
   if(MC_road.hitTest(x,bounds.yMin,true))
   {
      hitting = 4;
      MC_bugCar._y++;
      busted = true;
   }
   if(MC_road.hitTest(bounds.xMax,bounds.yMax,true))
   {
      MC_bugCar._x--;
      busted = true;
   }
   if(MC_road.hitTest(bounds.xMax,bounds.yMin,true))
   {
      MC_bugCar._x--;
      busted = true;
   }
   if(MC_road.hitTest(bounds.xMin,bounds.yMax,true))
   {
      MC_bugCar._x++;
      busted = true;
   }
   if(MC_road.hitTest(bounds.xMin,bounds.yMin,true))
   {
      MC_bugCar._x++;
      busted = true;
   }
}
function checkLoose(distance, car)
{
   if(!bln_play)
   {
      return undefined;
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
   var t = random(9 - numLevel);
   var _loc0_;
   var _loc2_;
   if(!(typeof (_loc0_ = t) != typeof (_loc2_ = 0) ? false : _loc0_ == _loc2_))
   {
      if(!(typeof _loc0_ != typeof (_loc2_ = 1) ? false : _loc0_ == _loc2_))
      {
         if(typeof _loc0_ != typeof (_loc2_ = 2) ? false : _loc0_ == _loc2_)
         {
            showPothole();
         }
      }
      else
      {
         showMud();
      }
   }
   else
   {
      showPuddle();
   }
}
function showPuddle()
{
   numObsLoops++;
   var point = getPoint();
   MC_puddle._x = point.x;
   MC_puddle._y = point.y;
   MC_puddle._rotation = random(360);
}
function showMud()
{
   numObsLoops++;
   var point = getPoint();
   MC_mud._x = point.x;
   MC_mud._y = point.y;
   MC_mud._rotation = random(360);
}
function showPothole()
{
   numObsLoops++;
   var point = getPoint();
   MC_pothole._x = point.x;
   MC_pothole._y = point.y;
   MC_pothole._rotation = random(360);
}
function getPoint()
{
   var ways = getBlockWays(arrMatrix[startY][startX]);
   var t = random(4);
   var _loc0_;
   var _loc2_;
   if(ways[t])
   {
      if(!(typeof (_loc0_ = t) != typeof (_loc2_ = 0) ? false : _loc0_ == _loc2_))
      {
         if(!(typeof _loc0_ != typeof (_loc2_ = 1) ? false : _loc0_ == _loc2_))
         {
            if(!(typeof _loc0_ != typeof (_loc2_ = 2) ? false : _loc0_ == _loc2_))
            {
               if(typeof _loc0_ != typeof (_loc2_ = 3) ? false : _loc0_ == _loc2_)
               {
                  var x = 420 - random(20);
                  var y = random(135) + 300;
               }
            }
            else
            {
               var x = random(15) + 400;
               var y = 320 - random(20);
            }
         }
         else
         {
            var x = 420 - random(20);
            var y = random(80) + 70;
         }
      }
      else
      {
         var x = random(10) + 400;
         var y = 320 - random(20);
      }
   }
   var point = new Object();
   point.x = x;
   point.y = y;
   return point;
}
stop();
arrMatrix = [[0,0,0,6,5,7,0,0,0,0,0,0,0,0,11,0,0,0,0],[6,7,6,8,9,4,5,10,10,7,0,0,0,0,11,0,0,0,0],[2,1,8,6,5,7,11,6,10,3,0,0,0,6,8,0,0,0,0],[2,4,5,3,11,11,9,1,5,8,6,5,5,8,6,5,7,0,0],[9,10,4,1,8,11,0,2,3,6,8,2,4,5,3,11,11,0,0],[0,0,0,9,10,3,0,11,2,1,5,1,7,9,1,8,11,0,0],[0,0,0,0,0,9,7,9,1,4,1,1,3,0,9,10,3,0,0],[0,0,0,6,5,7,9,5,3,6,8,2,3,0,6,5,1,7,0],[0,0,0,11,11,2,5,4,1,8,6,4,1,7,9,1,3,11,0],[0,0,0,11,9,1,4,10,8,0,2,10,8,11,6,8,2,3,0],[0,0,0,9,10,8,0,0,0,0,9,10,10,4,8,6,4,1,7],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,10,8,11],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,9,10,10,8]];
arrMatrixBg = [[0,0,0,29,27,26,0,0,0,0,0,0,0,0,5,0,0,0,0],[35,34,31,30,38,25,24,23,22,21,0,0,0,0,6,0,0,0,0],[36,33,32,45,46,49,86,87,88,20,0,0,0,8,7,0,0,0,0],[37,42,41,44,47,50,85,84,18,19,12,11,10,9,109,110,111,0,0],[38,39,40,43,48,51,0,83,17,14,13,93,106,107,108,119,112,0,0],[0,0,0,52,53,54,0,82,16,15,90,94,105,120,117,118,113,0,0],[0,0,0,0,0,55,56,81,80,89,91,95,104,0,116,115,114,0,0],[0,0,0,64,63,62,57,58,79,78,92,96,103,0,141,140,121,122,0],[0,0,0,65,72,61,60,59,76,77,98,97,102,148,142,139,138,123,0],[0,0,0,66,71,70,73,74,75,0,99,100,101,147,144,143,137,124,0],[0,0,0,67,68,69,0,0,0,0,151,150,149,146,145,135,136,125,126],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,132,133,134,127],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,131,130,129,128]];
var numScore = 0;
var numSpare;
var useSpare;
var skidDepth = 1;
var numLevel = 3;
var numLives = 3;
var arrPathItems = new Array("Left","Up","Right","Down");
var bugsStartX = [430,240,480,585,240];
var bugsStartY = [310,270,257,310,280];
var bugsStartA = [-90,90,180,-90,90];
var levelStartX = [4,7,13,15,4];
var levelStartY = [5,1,9,6,10];
var levelOldX = [5,6,13,16,3];
var levelOldY = [5,1,8,6,10];
var samX = [4,7,13,15,4];
var samY = [5,1,9,6,10];
var levelStartBlock = ["Right","Left","Up","Right","Left"];
howMuchSmoke = 0;
startGame();
