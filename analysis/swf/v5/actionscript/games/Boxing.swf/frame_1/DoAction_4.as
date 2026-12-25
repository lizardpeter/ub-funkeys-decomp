function init()
{
   blnPauseOnGameOff = false;
   blnEnemyBytesLoaded = false;
   lives = 3;
   points = 0;
   level = 0;
   lastLevel = 3;
   newLifeAt = lifeEvery = 2000;
   timer = 600;
   blnYouWon = false;
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
   storedSeed = g_numRandomSeed;
   topHud.powerDemonstrator._visible = false;
}
function displayStory()
{
}
function startNewLevel()
{
   level++;
   if(points > highestPoints)
   {
      highestPoints = points;
      saveUserData();
   }
   blnGameOn = false;
   decodeLevel(level);
   currentEnemyNum = -1;
}
function startNewRound()
{
   if(points > newLifeAt)
   {
      if(lives >= 3)
      {
         gotNewLife = false;
      }
      newLifeAt += lifeEvery;
   }
   livesCounter.gotoAndStop(4 - lives);
   livesCounterAdd.gotoAndStop(4 - (numEnemies - (currentEnemyNum + 1)));
   if(gotNewLife)
   {
      eval("livesCounter.life" + lives).gotoAndPlay(2);
   }
   doEnemyHpMorph(1);
   doHeroHpMorph(1);
   blnEnemyBytesLoaded = false;
   Mouse.hide();
   removeClips();
   currentEnemyNum++;
   timer = levelTime;
   initHero();
   introduceNewEnemy();
}
function loadPuzzleValues()
{
   count = 0;
   while(count < puzzle_XML.firstChild.childNodes.length)
   {
      levelArray[count] = puzzle_XML.firstChild.childNodes[count];
      count++;
   }
}
function decodeLevel(theNum)
{
   numEnemies = Number(levelArray[theNum].attributes.numEnemies);
   levelName = levelArray[theNum].attributes.name;
   levelStory = levelArray[theNum].attributes.levelStory;
   levelTitle = levelArray[theNum].attributes.levelTitle;
   bkgMc.bkg.removeMovieClip();
   enemyArray = new Array();
   count = 0;
   var _loc4_;
   var _loc9_;
   var _loc5_;
   var _loc10_;
   var _loc3_;
   var _loc11_;
   var _loc2_;
   var _loc6_;
   var _loc7_;
   var _loc8_;
   var _loc12_;
   while(count < numEnemies)
   {
      _loc4_ = levelArray[theNum].childNodes[count].attributes.enemyName;
      _loc9_ = levelArray[theNum].childNodes[count].attributes.enemyFace;
      _loc5_ = levelArray[theNum].childNodes[count].attributes.enemyMc;
      _loc10_ = levelArray[theNum].childNodes[count].attributes.enemyMoveFunction;
      _loc3_ = levelArray[theNum].childNodes[count].attributes.enemyInitFunction;
      _loc11_ = Number(levelArray[theNum].childNodes[count].attributes.enemyHitPoints);
      _loc2_ = Number(levelArray[theNum].childNodes[count].attributes.speed);
      _loc6_ = Number(levelArray[theNum].childNodes[count].attributes.powerLevel);
      _loc7_ = Number(levelArray[theNum].childNodes[count].attributes.hitsToDaze);
      _loc8_ = Number(levelArray[theNum].childNodes[count].attributes.dazedShortened);
      _loc12_ = Number(levelArray[theNum].childNodes[count].attributes.theHitsToDazeHero);
      enemyArray[count] = new Enemy(_loc4_,_loc9_,_loc5_,_loc10_,_loc3_,_loc11_,_loc2_,_loc6_,_loc7_,_loc8_,_loc12_);
      count++;
   }
}
function initHero()
{
   resetPowerLevel();
   totalHeroHitPoints = heroHitPoints = 200;
   heroHitAreas = new Array();
   heroHitAreas[0] = heroMc.hitArea0;
   heroHitAreas[0].doHitFunction = function(damage)
   {
      resetPowerLevel();
      blnMouseDown = false;
      startSpotX = 0;
      startSpotY = 0;
      cursor.gotoAndStop("holdFrame");
      if(++heroDazeLevel > hitsToDazeHero)
      {
         heroAction = "dazed";
         heroDazeLevel = 0;
         heroMc.gotoAndPlay("dazedFrame");
      }
      else
      {
         heroAction = "hitUp";
         heroMc.gotoAndPlay("hitUpFrame");
      }
      doHitHero(damage);
   };
   heroHitAreas[1] = heroMc.hitArea1;
   heroHitAreas[1].doHitFunction = function(damage)
   {
      resetPowerLevel();
      blnMouseDown = false;
      startSpotX = 0;
      startSpotY = 0;
      cursor.gotoAndStop("holdFrame");
      if(++heroDazeLevel > heroHitsToDaze)
      {
         heroAction = "dazed";
         heroDazeLevel = 0;
         heroMc.gotoAndPlay("dazedFrame");
      }
      else
      {
         heroAction = "hitUp";
         heroMc.gotoAndPlay("hitUpFrame");
      }
      doHitHero(damage);
   };
   heroAction = "rest";
   heroMc.gotoAndStop("restFrame");
   numHeroHitAreas = heroHitAreas.length;
   heroDazeLevel = 0;
}
function resetPowerLevel()
{
   heroPowerLevel = 1;
   topHud.hitPowerBar.maskWindow.gotoAndStop(1);
   topHud.powerDemonstrator._visible = false;
   fullPowerSound.stop();
}
function introduceNewEnemy()
{
   enemyDazeLevel = 0;
   currentEnemy = enemyArray[currentEnemyNum];
   enemyFace.gotoAndStop(currentEnemy.myFace);
   enemyName = currentEnemy.myName;
   totalEnemyHitPoints = enemyHitPoints = currentEnemy.myHitPoints;
   hitsToDaze = currentEnemy.myHitsToDaze;
   hitsToDazeHero = currentEnemy.myHitsToDazeHero;
   dazedShortened = currentEnemy.myDazedShortened;
   setupBoard();
}
function enemyBytesLoaded()
{
   trace("enemyBytesLoaded");
   blnEnemyBytesLoaded = true;
   if(_nGameMode == 1)
   {
      mcWaitingForOpponent.swapDepths(100);
      mcWaitingForOpponent.removeMovieClip();
   }
}
function letsGo()
{
   moveEnemyFunction = eval(currentEnemy.myMoveFunction);
   enemyInitFunction = eval(currentEnemy.myInitFunction);
   enemyInitFunction();
   heroAction = "rest";
   blnGameOn = true;
   startSpotting();
}
function startSpotting()
{
   currentSpotX = oldSpotX = _xmouse;
   currentSootY = oldSpotY = _ymouse;
   vX = 0;
   vY = 0;
}
function setupBoard()
{
   enemyMc.createEmptyMovieClip("enemyMc",5);
   enemyx = enemyMc._x = 0;
   readyFightMc.gotoAndPlay(2);
}
function inReadyStateNowLoadEnemy()
{
   enemyMc.enemyMc.loadMovie(path_s + "boxing/" + currentEnemy.myMc + ".swf");
}
function doAction(myAction)
{
   if(heroAction == "dodgeLeft" || heroAction == "dodgeRight" || heroAction == "dazed" || heroAction == "hitUp")
   {
      resetPowerLevel();
   }
   if(_nGameMode == 0 && heroAction != "knockedOut" && (myAction == "knockedOut" || heroAction == "rest" || myAction == "dazed"))
   {
      heroAction = myAction;
      heroMc.gotoAndPlay(myAction + "Frame");
      if(heroAction == "dodgeLeft" || heroAction == "dodgeRight")
      {
         dodgeSound.start();
      }
   }
   if(_nGameMode == 1 && heroAction != "knockedOut" && (heroAction == "rest" || myAction == "knockedOut" || myAction == "dazed"))
   {
      heroAction = myAction;
      heroMc.gotoAndPlay(myAction + "Frame");
      if(myAction == "knockedOut")
      {
         doHeroHpMorph(0);
      }
      if(heroAction == "dodgeLeft" || heroAction == "dodgeRight")
      {
         if(_nGameMode == 1)
         {
            cGamePlugin.sendAction(heroAction,0);
         }
         dodgeSound.start();
      }
   }
}
function heroHitCheck(hitX, hitY, damage)
{
   if(_nGameMode == 0)
   {
      countHA = 0;
      while(countHA < numEnemyHitAreas)
      {
         if(enemyHitAreas[countHA].hitTest(hitX,hitY,false) && blnGameOn)
         {
            enemyHitAreas[countHA].doHitFunction(damage);
            resetPowerLevel();
            return true;
         }
         countHA++;
      }
   }
   if(_nGameMode == 1)
   {
      if(cGamePlugin.getIsEnemyInZoneDamage())
      {
         doHitFunctionEnemy(damage);
         trace("heroPowerLevel=" + heroPowerLevel);
         cGamePlugin.sendAction(heroAction,damage * Math.floor(heroPowerLevel));
         resetPowerLevel();
         return true;
      }
      cGamePlugin.sendAction(heroAction,0);
   }
   missSound.start();
   resetPowerLevel();
   return false;
}
function doHitEnemy(damage)
{
   var damageDone = damage * Math.floor(heroPowerLevel);
   enemyHitPoints -= damageDone;
   if(_nGameMode == 0)
   {
      points += damage * Math.floor(heroPowerLevel) * 4;
   }
   doEnemyHpMorph(enemyHitPoints / totalEnemyHitPoints);
   if(enemyHitPoints <= 0 && _nGameMode == 0)
   {
      blnGameOn = false;
      knockOutSound.stop();
      knockOutSound.start();
      if(currentEnemyNum + 1 >= numEnemies)
      {
         yipKaiMsg.gotoAndPlay(1);
      }
      enemyAction = "knockedOut";
      resetPowerLevel();
      blnMouseDown = false;
      startSpotX = 0;
      startSpotY = 0;
      cursor.gotoAndStop("holdFrame");
      enemyMc.enemyMc.gotoAndPlay("knockedOutFrame");
   }
   else
   {
      if(damageDone > 75)
      {
         hit3Sound.stop();
         hit3Sound.start();
      }
      if(damageDone > 55)
      {
         hit3Sound.stop();
         hit3Sound.start();
      }
      if(damageDone > 35)
      {
         hit2Sound.stop();
         hit2Sound.start();
      }
      if(damageDone > 20)
      {
         hit2Sound.stop();
         hit2Sound.start();
      }
      if(damageDone > 10)
      {
         hit1Sound.stop();
         hit1Sound.start();
      }
      else
      {
         hit1Sound.stop();
         hit1Sound.start();
      }
   }
   var randomNumber = random(3);
   eval("heroGruntSound" + randomNumber).stop();
   eval("heroGruntSound" + randomNumber).start();
}
function enemyHitCheck(hitX, hitY, damage)
{
   if(_nGameMode == 0)
   {
      hitX += enemyMc._x;
      hitY += enemyMc._y;
      countHA = 0;
      while(countHA < numHeroHitAreas)
      {
         if(heroHitAreas[countHA].hitTest(hitX,hitY,false))
         {
            heroHitAreas[countHA].doHitFunction(damage);
            return undefined;
         }
         countHA++;
      }
      if(damage > 1)
      {
         enemyDazeLevel += damage / 2;
      }
      missSound.start();
   }
   if(_nGameMode == 1)
   {
      if(heroHitPoints - enemyMc.nDamage > 0)
      {
         doHitFunction(enemyMc.nDamage);
         enemyMc.nDamage = 0;
      }
      else
      {
         missSound.start();
      }
   }
}
function doHitHero(damage)
{
   var damageDone = damage * currentEnemy.myPowerLevel;
   if(_nGameMode == 0)
   {
      points -= Math.floor(damage * currentEnemy.myPowerLevel / 3);
      heroHitPoints -= damage * currentEnemy.myPowerLevel;
      if(points < 0)
      {
         points = 0;
      }
   }
   else
   {
      heroHitPoints = damage;
      if(heroHitPoints <= 0)
      {
         blnGameOn = false;
      }
   }
   doHeroHpMorph(heroHitPoints / totalHeroHitPoints);
   if(heroHitPoints <= 0 && _nGameMode == 0)
   {
      blnGameOn = false;
      knockOutSound.start();
      knockOutSound.stop();
      resetPowerLevel();
      blnMouseDown = false;
      startSpotX = 0;
      startSpotY = 0;
      cursor.gotoAndStop("holdFrame");
      doAction("knockedOut");
   }
   else
   {
      if(damageDone > 40)
      {
         hit3Sound.stop();
         hit3Sound.start();
      }
      if(damageDone > 30)
      {
         hit3Sound.stop();
         hit3Sound.start();
      }
      if(damageDone > 20)
      {
         hit2Sound.stop();
         hit2Sound.start();
      }
      if(damageDone > 10)
      {
         hit2Sound.stop();
         hit2Sound.start();
      }
      if(damageDone > 5)
      {
         hit2Sound.stop();
         hit2Sound.start();
      }
      else
      {
         hit1Sound.stop();
         hit1Sound.start();
      }
   }
   var randomNumber = random(3);
   eval("enemyMGruntSound" + randomNumber).stop();
   eval("enemyMGruntSound" + randomNumber).start();
}
function controlMouseMovement()
{
   if(blnMouseDown == false)
   {
      vX = (vX + currentSpotX - oldSpotX) / vDamper;
      vY = (vY + currentSpotY - oldSpotY) / vDamper;
      oldSpotX = currentSpotX;
      oldSpotY = currentSpotY;
      if(vX < -100)
      {
         doAction("dodgeLeft");
      }
      else if(vX > 100)
      {
         doAction("dodgeRight");
      }
   }
   else if(heroPowerLevel < maxPowerLevel)
   {
      heroPowerLevel += 0.8;
      topHud.hitPowerBar.maskWindow.gotoAndStop(Math.floor(heroPowerLevel));
   }
   else if(topHud.powerDemonstrator._visible == false)
   {
      topHud.powerDemonstrator._visible = true;
      fullPowerSound.start();
   }
}
function doEnemyHpMorph(num)
{
   enemyHpMeter.gotoAndStop(Math.floor(1 + (16 - 16 * num)));
}
function doHeroHpMorph(num)
{
   heroHpMeter.gotoAndStop(Math.floor(1 + (16 - 16 * num)));
}
function calculateStrike()
{
   releaseSpotX = _xmouse;
   releaseSpotY = _ymouse;
   dX = releaseSpotX - startSpotX;
   dY = releaseSpotY - startSpotY;
   if(dY < -100)
   {
      if(heroPowerLevel >= maxPowerLevel)
      {
         doAction("upperCut");
      }
      else if(startSpotX > 400)
      {
         doAction("jabRight");
      }
      else
      {
         doAction("jabLeft");
      }
   }
   else if(Math.abs(dX) > 200)
   {
      if(releaseSpotX > 400)
      {
         doAction("roundhouseLeft");
      }
      else
      {
         doAction("roundhouseRight");
      }
   }
   else if(dY > 120)
   {
      doAction("headButt");
   }
   else
   {
      resetPowerLevel();
   }
}
function knockedOutHero()
{
   if(points > 200)
   {
      points -= 200;
   }
   lives--;
   livesCounter.gotoAndStop(4 - lives);
   if(lives <= 0)
   {
      displayMsg("YOU FAILED",60,"_parent.gameOver");
      stdDisplayMsg.redOut.gotoAndPlay("redOutFrame");
      loseSound.start();
   }
   else
   {
      displayMsg("GET UP!",60,"_parent.startNewRound");
      stdDisplayMsg.redOut.gotoAndPlay("greyOutFrame");
      loseSound.start();
      currentEnemyNum--;
   }
}
function knockedOutEnemy()
{
   if(currentEnemyNum + 1 >= numEnemies)
   {
      if(level == lastLevel)
      {
         winSound.start();
         blnYouWon = true;
         displayMsg("YOU WIN!",60,"_parent.gameOver");
         stdDisplayMsg.redOut.gotoAndPlay("blackOutFrame");
      }
      else
      {
         winSound.start();
         displayMsg("WELL DONE!",30,"_parent.endLevel");
         stdDisplayMsg.redOut.gotoAndPlay("blackOutFrame");
      }
   }
   else
   {
      winSound.start();
      displayMsg("GOOD WORK!",30,"_parent.startNewRound");
      stdDisplayMsg.redOut.gotoAndStop(1);
   }
   livesCounterAdd.gotoAndStop(4 - (numEnemies - (currentEnemyNum + 1)));
}
function playHitSound(type)
{
   var randomNumber = random(3);
   eval("enemyMGruntSound" + randomNumber).stop();
   eval("enemyMGruntSound" + randomNumber).start();
}
function endLevel()
{
   enemyMc.unloadMovie(enemyMc);
   bkgMc.removeMovieClip(bkg);
   blnEnemyBytesLoaded = false;
   gotoAndStop("playGameFrame");
}
function gameOver()
{
   if(highestPoints < points)
   {
      highestPoints = points;
   }
   timeWarningSound.stop();
   saveUserData();
   blnGameOn = false;
   removeClips();
   _parent.gameOver(points);
}
function removeClips()
{
}
function gamePause(flag)
{
   trace("gamePause");
   if(flag == true)
   {
      if(_nGameMode == 1)
      {
         cursor.visible = false;
         Mouse.show();
         _bPause = true;
         return undefined;
      }
      if(blnGameOn)
      {
         blnGameOn = false;
         blnPauseOn = true;
         Mouse.show();
         trace("gamePause" + blnPauseOn);
         if(heroMc._currentframe == 0)
         {
            blnHeroStopped = false;
         }
         else
         {
            heroMc.stop();
            blnHeroStopped = true;
         }
         if(enemyMc.enemyMc._currentframe == 0)
         {
            blnEnemyStopped = false;
         }
         else
         {
            enemyMc.enemyMc.stop();
            blnEnemyStopped = true;
         }
      }
      else if(readyFightMc._x == 0)
      {
         readyFightMc.stop();
      }
      else
      {
         blnPauseOnGameOff = true;
      }
   }
   else
   {
      if(_nGameMode == 1)
      {
         cursor.visible = true;
         Mouse.hide();
         _bPause = false;
         return undefined;
      }
      if(blnPauseOn)
      {
         unpauseFunction();
      }
      else if(readyFightMc._x == 0)
      {
         readyFightMc.play();
      }
      else
      {
         blnPauseOnGameOff = false;
      }
   }
}
function pauseFunction()
{
   if(blnGameOn)
   {
      blnGameOn = false;
      blnPauseOn = true;
      if(heroMc._currentframe == 0)
      {
         blnHeroStopped = false;
      }
      else
      {
         heroMc.stop();
         blnHeroStopped = true;
      }
      if(enemyMc.enemyMc._currentframe == 0)
      {
         blnEnemyStopped = false;
      }
      else
      {
         enemyMc.enemyMc.stop();
         blnEnemyStopped = true;
      }
   }
   else if(blnPauseOn)
   {
      unpauseFunction();
   }
}
function unpauseFunction()
{
   blnGameOn = true;
   blnPauseOn = false;
   trace("off" + blnPauseOn);
   if(blnHeroStopped == true)
   {
      heroMc.play();
   }
   if(blnEnemyStopped == true)
   {
      enemyMc.enemyMc.play();
   }
}
function showMenuFunction()
{
   if(blnGameOn)
   {
      pauseFunction();
      menuScreen._x = 0;
      menuScreen.musicMc.gotoAndPlay(1);
      menuScreen.soundMc.gotoAndPlay(1);
   }
}
function playAgain()
{
   gotoAndStop("startFrame");
   play();
}
function helpMessageOk()
{
   clickSound.start();
   helpMessage._x = -500;
   helpMessage.gotoAndStop(1);
   blnGameOn = true;
}
function pauseMessageOk()
{
   clickSound.start();
   blnGameOn = true;
   blnGamePaused = false;
}
function submitScoreMessageYes()
{
   clickSound.start();
   gameOver();
}
function submitScoreMessageNo()
{
   clickSound.start();
   blnGameOn = true;
}
function startButton()
{
   gotoAndStop("loadingFrame");
   play();
   clickSound.start();
}
function initClickBackground()
{
   mcClickField.useHandCursor = false;
   mcClickField.onRollOut = mcClickField.onDragOut = mx.utils.Delegate.create(this,this.onMouseRollOut);
   mcClickField.onRollOver = mcClickField.onDragOver = mx.utils.Delegate.create(this,this.onMouseRollOver);
   mcClickField.onPress = mx.utils.Delegate.create(this,this.onMouseDOWN);
   mcClickField.onRelease = mx.utils.Delegate.create(this,this.onMouseUP);
}
function onMouseRollOver()
{
   if(blnGameOn)
   {
      Mouse.hide();
   }
}
function onMouseRollOut()
{
   Mouse.show();
   onMouseUP();
}
function onMouseDOWN()
{
   if(getTimer() - _nTimer < cGamePlugin._nDelayKick && _nGameMode == 1)
   {
      return undefined;
   }
   _nTimer = getTimer();
   if(blnGameOn)
   {
      blnMouseDown = true;
      startSpotX = _xmouse;
      startSpotY = _ymouse;
      pressTime = my_date.getTime();
      cursor.gotoAndStop("punchFrame");
   }
}
function onMouseUP()
{
   if(blnGameOn && blnMouseDown)
   {
      blnMouseDown = false;
      calculateStrike();
      startSpotX = 0;
      startSpotY = 0;
      cursor.gotoAndPlay("punchFrame");
      splashScreen.attachMovie("cursorSplash","CS" + numSplashes,numSplashes);
      splashScreen["CS" + numSplashes]._x = _xmouse;
      splashScreen["CS" + numSplashes]._y = _ymouse;
      numSplashes++;
   }
}
function clearClickBackground()
{
   delete mcClickField.onRollOut;
   delete mcClickField.onMouseDown;
   delete mcClickField.onMouseUp;
   delete mcClickField.onDragOut;
}
function createNewUser()
{
}
function saveUserData()
{
}
function loadUserData()
{
}
var _bPause = false;
