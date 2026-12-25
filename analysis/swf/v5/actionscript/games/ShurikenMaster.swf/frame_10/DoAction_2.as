function getReady()
{
   trace("get ready");
   mcSight._rotation = 0;
   mcSight.gotoAndStop("start");
   trace("cv" + centerX);
   mcSight._x = centerX;
   mcSight._y = centerY;
   mcSight.numRotation = 0;
   newDart();
}
function moveByCircle()
{
   blnMotion = true;
   mcSight.blnRotation = true;
}
function moveByLine()
{
   mcSight.blnRotation = false;
   mcSight.numRotation = 0;
   mcSight.play();
}
function startPower()
{
   strength_bar.start();
   mcSight.stop();
   blnMotion = false;
   mcPower.numRotation = 0;
   mcPower.play();
}
function playDart()
{
   mcPower.numRotation = 0;
   blnPlay = false;
   mcSight._x += 1000;
   mcPower.stop();
   getPower();
   mcDart.play();
   dartsLeft--;
}
function getPower()
{
   soundBar.stop();
   strength_bar.stop();
   var _loc1_ = mcPower._currentframe;
   if(_loc1_ > 22)
   {
      _loc1_ = 45 - _loc1_;
   }
   if(_loc1_ == 10 || _loc1_ == 11)
   {
      power = 0;
   }
   else if(_loc1_ < 10)
   {
      power = 10 - _loc1_;
   }
   else if(_loc1_ > 11)
   {
      power = - (_loc1_ - 11);
   }
}
function moveDart()
{
   if(blnMotion)
   {
      getSightPos();
      mcDart._x = point.x;
      mcDart._y = point.y;
   }
}
function getSightPos()
{
   point = new Object();
   point.x = mcSight.mcCenter._x;
   point.y = mcSight.mcCenter._y;
   mcSight.localToGlobal(point);
}
function throwDart()
{
   numPress = 0;
   blnMotion = false;
   playDart();
   power = 30;
}
function showDarts()
{
   ninja_star_load.start();
   numSmallDepths = startSmallDepths;
   trace(dartsLeft);
   i = 0;
   while(i < totalDarts)
   {
      duplicateMovieClip("mcSmallDart",String(numSmallDepths),16384 + numSmallDepths);
      eval(String(numSmallDepths))._x = smallStartX + smallSpaceX * i / 6;
      eval(String(numSmallDepths))._y = smallStartY;
      numSmallDepths++;
      trace(i);
      i++;
   }
}
function checkSmallDarts()
{
   if(numDepths - startDartDepths == 3)
   {
      trace("TRUE!!!!!");
      removeDarts();
      return true;
   }
   trace("FALSE!!!!");
   return false;
}
function newDart()
{
   trace("are you getting here?");
   dartsUsed++;
   trace("darts used" + dartsUsed);
   blnCheck = false;
   removeSmallDart();
   duplicateMovieClip("mcDartPrototype","mcDart",16384 + numDepths);
   numDepths++;
   getSightPos();
   mcDart._x = point.x;
   mcDart._y = point.y;
}
function removeDarts()
{
   var i = 1;
   while(i < 4)
   {
      trace(eval(i + startDartDepths));
      eval(i + startDartDepths).removeMovieClip();
      i++;
   }
   numDepths = startDartDepths;
}
function removeSmallDart()
{
   trace("removing Small darts from the board");
   trace("numSmallDepths" + numSmallDepths);
   numSmallDepths--;
   trace(eval(String(numSmallDepths)));
   eval(String(numSmallDepths)).removeMovieClip();
   trace("done");
}
function gameOver(flag)
{
   blnPlay = false;
   mcEndGame._y = 170;
   mcEndGame.swapDepths(9001);
   mcDialog._y = -1000;
   mcTimer.gotoAndStop(7);
   if(flag)
   {
      mcEndGame.gotoAndStop(2);
   }
   gotoAndStop("gameOverFrame");
   play();
}
function showDialog()
{
   blnPlay = false;
   mcDialog._y = 179;
   mcDialog.swapDepths(9000);
}
function Continue()
{
   blnPlay = true;
   mcDialog._y = -1000;
}
function showNextNumber()
{
   if(numCount - 1000 >= 18)
   {
      deleteNumbers();
   }
   else
   {
      spongeNumber();
   }
   if(firstTime)
   {
      numComulative = 0;
   }
   numRemaining -= numComulative;
   if(endGame)
   {
      numRemaining = 0;
   }
   numComulative = 0;
   numCount++;
   firstTime = false;
}
function spongeNumber()
{
   duplicateMovieClip("mcLine",String(numCount + 100),16384 + (numCount + 100));
   eval(String(numCount + 100))._x = eval(String(numCount - 1))._x;
   eval(String(numCount + 100))._y = eval(String(numCount - 1))._y;
}
function deleteNumbers()
{
   var i = 0;
   while(i < 18)
   {
      removeMovieClip(eval(String(i + 1000)));
      removeMovieClip(eval(String(i + 1100)));
      numCount = 1000;
      i++;
   }
}
function checkHit()
{
   blnCheck = true;
}
function addPoints(num, sector)
{
   trace("addpoints");
   if(mcBorder.hitTest(mcDart._x,mcDart._y,true))
   {
      fallDart();
      showNextNumber();
      return undefined;
   }
   blnCheck = false;
   blnPlay = true;
   mcDart._name = numDepths;
   hit_board.start();
   mcPower.gotoAndStop(1);
   calculatePoints(num,sector);
   doRegular(sector);
}
function calculatePoints(num, sector)
{
   if(sector == "double")
   {
      strMessage = num + "\nX         \n 2";
      setState(num);
      setState(num);
   }
   else if(sector == "triple")
   {
      strMessage = num + "\nX         \n 3";
      setState(num);
      setState(num);
      setState(num);
   }
   else if(sector == "bull" || sector == "bulldouble")
   {
      strMessage = _parent.getMessage("mg_sm1");
      if(strMessage == undefined)
      {
         strMessage = "\n BULLSEYE!";
      }
      setState(num);
   }
   else
   {
      strMessage = num;
      setState(num);
   }
}
function createRenderArea(arrScores, startX, startY, index)
{
   var i = 0;
   while(i < 7)
   {
      clipname = "renderarea" + (i + index);
      scoreBoardArea.attachMovie("renderitem",clipname,(i + index) * 10);
      arrScores[i] = eval("scoreBoardArea." + clipname);
      trace(arrScores[i]);
      arrScores[i]._y = startY + i * 24;
      arrScores[i]._x = startX - 14;
      if(i == 6)
      {
         arrScores[i].edText = "B";
      }
      else
      {
         arrScores[i].edText = 20 - i;
      }
      i++;
   }
}
function setState(sector)
{
   trace("sect" + sector);
   if(sector == 50)
   {
      if(arrScores[6]._currentframe < 4)
      {
         arrScores[6].nextFrame();
         numHitSuccesses++;
      }
   }
   if(sector < 15)
   {
      return undefined;
   }
   if(sector == 25 || sector == 50)
   {
      if(arrScores[6]._currentframe < 4)
      {
         arrScores[6].nextFrame();
         numHitSuccesses++;
      }
   }
   else if(arrScores[20 - sector]._currentframe < 4)
   {
      arrScores[20 - sector].nextFrame();
      numHitSuccesses++;
   }
   trace("bonuspoints" + numHitSuccesses);
   testCricketScore();
}
function testCricketScore()
{
   var _loc1_ = 0;
   while(_loc1_ < 7)
   {
      if(arrScores[_loc1_]._currentframe != 4)
      {
         return undefined;
      }
      trace(arrScores[_loc1_]._currentframe);
      _loc1_ = _loc1_ + 1;
   }
   gameOver(true);
}
function fallDart()
{
   mcDart.gotoAndPlay("fall");
   star_falls_off.start();
   mcDart._name = numDepths;
   mcPower.gotoAndStop(1);
   blnCheck = false;
   blnPlay = true;
   strMessage = _parent.getMessage("mg_sm2");
   if(strMessage == undefined)
   {
      strMessage = "YOUR SHURIKEN FELL OFF, 0 POINTS";
   }
}
function doRegular(sector)
{
   trace("doregular");
   if(numRemaining - numPts == 0)
   {
      numRemaining = 0;
      showNextNumber();
      gameOver(true);
      return undefined;
   }
   if(dartsLeft <= 0)
   {
      trace("should continue");
      gameOver(false);
      return undefined;
   }
   if(numRemaining - numPts < 0)
   {
      strMessage = "YOU MUST GET TO 0 EXACTLY";
      showNextNumber();
      return undefined;
   }
   if(sector == "bull" || sector == "bulldouble")
   {
      bullseyeSound.start();
   }
   numRemaining -= numPts;
   showNextNumber();
}
function soundOff()
{
   soundDart.setVolume(0);
   soundHit.setVolume(0);
   soundFall.setVolume(0);
   soundBull.setVolume(0);
}
function soundOn()
{
   soundDart.setVolume(100);
   soundHit.setVolume(100);
   soundFall.setVolume(100);
   soundBull.setVolume(100);
}
stop();
if(_parent == undefined)
{
   this.gotoAndStop(3);
}
firstTime = true;
mcDialog._y = -1000;
mcEndGame._y = -1000;
mcSight.stop();
mcPower.stop();
mcSight._x += 1000;
startDartDepths = 55;
startSmallDepths = 0;
numHitSuccesses = 0;
numCount = 1000;
numDepths = startDartDepths;
smallStartX = 20;
smallStartY = 565;
smallSpaceX = 85;
numPosY = 165;
numPosX = 100;
mcTimer.play();
numRemaining = 301;
dartsUsed = 0;
totalDarts = 55;
showDarts();
blnPlay = true;
arrScores = new Array();
createRenderArea(arrScores,0,0,10);
if(gameMode == "301")
{
   numRemaining = 301;
   trace(numRemaining);
   dartsLeft = 40;
   strMessage = "YOU MUST HIT A DOUBLE TO START";
   showNextNumber();
   return numRemaining;
}
if(gameMode == "501")
{
   numRemaining = 501;
   dartsLeft = totalDarts;
   strMessage = "";
   showNextNumber();
   return numRemaining;
}
