function gamePause(flag)
{
   if(flag == true)
   {
      trace("pause");
      Mouse.show();
      newCursor._alpha = 0;
      blnGameOn = false;
      checkBeforeGameOn = false;
   }
   else
   {
      checkBeforeGameOn = true;
      newCursor._alpha = 100;
      if(pausedBeforeStarting)
      {
         u_fStartGame();
         pausedBeforeStarting = false;
         return undefined;
      }
      Mouse.hide();
      blnGameOn = true;
   }
}
function init()
{
   lives = 3;
   level = 1;
}
function createGameBoard()
{
}
function startNewRound()
{
   blnGameOn = false;
   blnGameOn = true;
}
function generateMosquitoMaybe()
{
   if(willMosqAppearCounter > g_fGetRandomValue(5000) && movingMosquitos < 5)
   {
      willMosqAppearCounter -= 10;
      totalMosquitos++;
      movingMosquitos++;
      trace("mM" + movingMosquitos);
      var mosquitoName = "mosquito" + totalMosquitos;
      gameField.attachMovie("mosquitoProto",mosquitoName,10000 + totalMosquitos);
      mosquitoName = eval("gameField." + mosquitoName);
      mosquitoName.maxSpeed = g_fGetRandomValue(maxSpeed);
      mosquitoName.minSpeed = minSpeed;
      if(g_fGetRandomValue(2) == 0)
      {
         mosquitoName.flyDirection = -1;
      }
      else
      {
         mosquitoName.flyDirection = 1;
      }
      mosquitoName._x = flyableMinWidth + g_fGetRandomValue(flyableMaxWidth);
      mosquitoName._y = startingZone;
      mosquitoName.directionChangeRate = directionChangeRate;
      mosquitoName.myNum = movingMosquitosArray.length;
      mosquitoName.myName = "mosquito" + totalMosquitos;
      movingMosquitosArray.push(mosquitoName);
      if(willMosqAppearCounter < nextWaveAt)
      {
         nextWave();
      }
   }
}
function nextWave()
{
   trace("Next wave");
   maxSpeed += 0.1;
   appearenceRate += 1;
   nextWaveAt += 3;
   willMosqAppearCounter = appearenceRate;
   level++;
   g_numRandomSeed = numOriginalSeed + level;
   g_fSendStep("<gamelevel nlevel=\'" + level + "\' timer=\'" + timer + "\' pnts=\'" + points + "\' itch=\'" + itch + "\' roundRandSeed=\'" + g_numRandomSeed + "\'>");
   mcAvatar.setScore(points);
}
function moveMosquitos()
{
   count = 0;
   while(count < movingMosquitosArray.length)
   {
      if(movingMosquitosArray[count] != undefined)
      {
         if(movingMosquitosArray[count]._y < ySlopeStart + movingMosquitosArray[count]._x && movingMosquitosArray[count]._y < yLow && (movingMosquitosArray[count]._x < xFar || movingMosquitosArray[count]._y < yHigh))
         {
            movingMosquitosArray[count]._y += movingMosquitosArray[count].minSpeed + movingMosquitosArray[count].maxSpeed;
            movingMosquitosArray[count]._x += movingMosquitosArray[count].flyDirection * (movingMosquitosArray[count].minSpeed + movingMosquitosArray[count].maxSpeed);
            if(g_fGetRandomValue(2000) < directionChangeRate * (1000 / (60 * frameRate)))
            {
               if(g_fGetRandomValue(2) == 0)
               {
                  movingMosquitosArray[count].flyDirection = -1;
               }
               else
               {
                  movingMosquitosArray[count].flyDirection = 1;
               }
               spidersWalking = new Sound(this);
               spidersWalking.attachSound("spider_walking_loop.");
               spidersWalking.start(0,99);
            }
            if(movingMosquitosArray[count]._x > flyableMaxWidth || movingMosquitosArray[count]._y > 300 && movingMosquitosArray[count]._x > 500)
            {
               movingMosquitosArray[count].flyDirection = -1;
            }
            if(movingMosquitosArray[count]._x < flyableMinWidth)
            {
               movingMosquitosArray[count].flyDirection = 1;
            }
            if(!(movingMosquitosArray[count]._y < ySlopeStart + movingMosquitosArray[count]._x && movingMosquitosArray[count]._y < yLow && (movingMosquitosArray[count]._x < xFar || movingMosquitosArray[count]._y < yHigh)))
            {
               if(movingMosquitosArray[count]._currentframe < 3)
               {
                  addBiteHere(movingMosquitosArray[count].myName,movingMosquitosArray[count]._x,movingMosquitosArray[count]._y);
                  movingMosquitosArray[count].gotoAndStop("SuckingFrame");
               }
            }
         }
         else if(eval("biteField.biteBy" + movingMosquitosArray[count].myName).itchFactor < maxItchPerBite)
         {
            eval("biteField.biteBy" + movingMosquitosArray[count].myName).itchFactor += 2;
            eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._height = 30 * (eval("biteField.biteBy" + movingMosquitosArray[count].myName).itchFactor / maxItchPerBite);
            eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._width = 40 + 10 * (eval("biteField.biteBy" + movingMosquitosArray[count].myName).itchFactor / maxItchPerBite);
            eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._y = 20 - eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._height / 2;
            eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._x = 8 - eval("biteField.biteBy" + movingMosquitosArray[count].myName).swelling._width / 2;
         }
      }
      count++;
   }
}
function addBiteHere(biteN, biteX, biteY)
{
   var biteName = "biteBy" + biteN;
   biteField.attachMovie("biteProto",biteName,biteArray.length);
   biteName = eval("biteField." + biteName);
   biteName.itchFactor = 1;
   biteName._x = biteX;
   biteName._y = biteY;
   biteName.culprit = biteN;
   biteName.myNum = biteArray.length;
   biteArray.push(biteName);
}
function doScratch(theNum)
{
   scratchSnd.start();
   biteArray[theNum].itchFactor -= 10;
   biteArray[theNum].swelling._height = 30 * (biteArray[theNum].itchFactor / maxItchPerBite);
   biteArray[theNum].gotoAndPlay();
   if(biteArray[theNum].itchFactor <= 0)
   {
      biteArray[theNum].itchFactor = 0;
      if(eval("biteField." + biteArray[theNum].culprit) == undefined)
      {
         biteArray[theNum].removeMovieClip();
      }
   }
}
function clickedOnMosquito(myNum)
{
   if(blnGameOn)
   {
      myHit = new Sound(this);
      myHit.attachSound("hit_spider");
      myHit.start();
      movingMosquitos--;
      movingMosquitosArray[myNum].gotoAndPlay("killFrame");
      if(movingMosquitos == 0)
      {
         movingMosquitosArray.splice(0);
      }
      points += 20 + level;
      mcAvatar.setScore(points);
   }
}
function registerItch()
{
   var _loc2_ = 0;
   countB = 0;
   while(countB < biteArray.length)
   {
      if(biteArray[countB].itchFactor != undefined)
      {
         _loc2_ += biteArray[countB].itchFactor;
      }
      countB++;
   }
   if(_loc2_ > 0)
   {
      if(scratchMessage._visible == false)
      {
         scratchMessage._visible = true;
         scratchMessage._x = scratchMessageX;
         scratchMessage._y = scratchMessageY;
         scratchMessageTime = 0;
      }
   }
   else
   {
      scratchMessage._visible = false;
   }
   itch += _loc2_;
   if(itch >= itchForGameOver)
   {
      gameOver();
   }
   if(itch < itchForGameOver / 5)
   {
      itchMeter.gotoAndStop(1);
      if(alreadybubbled != 1)
      {
         bubbles = new Sound(this);
         bubbles.attachSound("meter_goes_up");
         bubbles.start();
         alreadybubbled = 1;
      }
   }
   else if(itch < 2 * (itchForGameOver / 5))
   {
      itchMeter.gotoAndStop(2);
      if(alreadybubbled != 2)
      {
         bubbles = new Sound(this);
         bubbles.attachSound("meter_goes_up");
         bubbles.start();
         alreadybubbled = 2;
      }
   }
   else if(itch < 3 * (itchForGameOver / 5))
   {
      itchMeter.gotoAndStop(3);
      if(alreadybubbled != 3)
      {
         bubbles = new Sound(this);
         bubbles.attachSound("meter_goes_up");
         bubbles.start();
         alreadybubbled = 3;
      }
   }
   else if(itch < 4 * (itchForGameOver / 5))
   {
      itchMeter.gotoAndStop(4);
      if(alreadybubbled != 4)
      {
         bubbles = new Sound(this);
         bubbles.attachSound("meter_goes_up");
         bubbles.start();
         alreadybubbled = 4;
      }
   }
   else
   {
      itchMeter.gotoAndStop(5);
      if(alreadybubbled != 5)
      {
         bubbles = new Sound(this);
         bubbles.attachSound("meter_goes_up");
         bubbles.start();
         alreadybubbled = 5;
      }
   }
   itchMeter.itchMeterText.text = Math.floor(itch / 1000) + "%";
}
function doNextLevel()
{
   blnGameOn = false;
   removeClips();
   level++;
   newRoundMessage.gotoAndPlay(2);
}
function gameOver()
{
   blnGameOn = false;
   removeClips();
   _parent.setScore(points);
   _parent.gameOver(points);
}
function removeClips()
{
   gameField.removeMovieClip();
   var _loc1_ = movingMosquitosArray.length;
   countA = 0;
   while(countA < _loc1_)
   {
      movingMosquitosArray[countA].smallBuzzSnd.stop();
      movingMosquitosArray[countA].gulpSnd.stop();
      movingMosquitosArray[countA].removeMovieClip();
      countA++;
   }
   movingMosquitosArray.splice(0);
   _loc1_ = biteArray.length;
   countA = 0;
   while(countA < _loc1_)
   {
      biteArray[countA].removeMovieClip();
      countA++;
   }
   biteArray.splice(0);
}
_quality = "BEST";
alreadybubbled = 0;
blnGameOn = true;
_global.myMosquitoGame.onEnterFrame = function()
{
   if(_parent == undefined)
   {
      this.gotoAndStop(10);
   }
   if(blnGameOn)
   {
      if((_xmouse < 700 || _ymouse > 100) && !overHelp)
      {
         newCursor._alpha = 100;
         Mouse.hide();
      }
      else
      {
         newCursor._alpha = 0;
         Mouse.show();
      }
   }
   else
   {
      newCursor._alpha = 0;
      Mouse.show();
   }
   var _loc4_;
   if(_global.myMosquitoGame.timer >= 0)
   {
      _global.myMosquitoGame.clock.text = Math.floor(_global.myMosquitoGame.timer / 60);
      _global.myMosquitoGame.clock.text += ":";
      _loc4_ = String(Math.floor(_global.myMosquitoGame.timer % 60));
      if(_loc4_.length == 1)
      {
         _loc4_ = "0" + _loc4_;
      }
      _global.myMosquitoGame.clock.text += _loc4_;
   }
   else if(_global.myMosquitoGame.blnGameOn)
   {
      gameOver();
   }
   if(_global.myMosquitoGame.blnGameOn)
   {
      generateMosquitoMaybe();
      moveMosquitos();
      registerItch();
      if(scratchMessageTime < 6 && scratchMessage._visible)
      {
         scratchMessageTime += 1 / _global.myMosquitoGame.frameRate * 1;
      }
      scratchMessage._x = scratchMessageX + random(scratchMessageTime);
      scratchMessage._y = scratchMessageY + random(scratchMessageTime) - random(scratchMessageTime);
   }
};
_global.myMosquitoGame.onMouseMove = function()
{
   if(_currentframe == 59)
   {
      newCursor._x = _xmouse;
      newCursor._y = _ymouse;
   }
   else
   {
      newCursor._x = -100;
      newCursor._y = -100;
   }
   if(newCursor._y > -100)
   {
      slapNow = false;
      if(newCursor._currentframe == 1)
      {
         newCursor.gotoAndStop("scratchUpFrame");
         trace("should tilt down");
      }
   }
   else
   {
      slapNow = true;
      if(newCursor._currentframe == 3)
      {
         newCursor.gotoAndStop("slapUpFrame");
      }
   }
};
_global.myMosquitoGame.onMouseDown = function()
{
   if(slapNow)
   {
      newCursor.gotoAndStop("slapDownFrame");
   }
   else
   {
      newCursor.gotoAndStop("scratchDownFrame");
   }
};
_global.myMosquitoGame.onMouseUp = function()
{
   if(slapNow)
   {
      newCursor.gotoAndStop("slapUpFrame");
   }
   else
   {
      newCursor.gotoAndStop("scratchUpFrame");
   }
};
