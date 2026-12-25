function init()
{
   lives = 3;
   points = 0;
   level = 0;
   lastLevel = 7;
   newLifeAt = lifeEvery = 1000;
   timer = 600;
   blnYouWon = false;
   g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
   storedSeed = g_numRandomSeed;
}
function startNewLevel()
{
   _root.level++;
   if(points > highestPoints)
   {
      highestPoints = points;
      saveUserData();
   }
   blnGameOn = false;
   decodeLevel(_root.level);
}
function startNewRound()
{
   Mouse.hide();
   removeClips();
   timer = levelTime;
   initHero();
}
function loadPuzzleValue()
{
   _global.sumofvisible = 0;
   count = 0;
   while(count < puzzle_XML.childNodes[0].childNodes.length)
   {
      levelArray[count] = puzzle_XML.childNodes[0].childNodes[count];
      count++;
   }
   var _loc4_ = 1;
   while(_loc4_ < 30)
   {
      _root.movesScreen["arrows_" + _loc4_]._visible = false;
      _root.movesScreen["arrows_" + _loc4_].gotoAndStop(1);
      _root.movesScreen["moves_" + _loc4_].textColor = 16777215;
      _loc4_ = _loc4_ + 1;
   }
   var count = 0;
   var _loc8_;
   var _loc3_;
   var _loc6_;
   var _loc7_;
   var _loc5_;
   while(count < puzzle_XML.childNodes[1].childNodes.length)
   {
      _loc8_ = puzzle_XML.childNodes[1].childNodes[count].attributes.name;
      _loc3_ = puzzle_XML.childNodes[1].childNodes[count].attributes.moveList;
      _loc6_ = Number(puzzle_XML.childNodes[1].childNodes[count].attributes.pointValue);
      _loc7_ = puzzle_XML.childNodes[1].childNodes[count].attributes.requiredState;
      _loc5_ = puzzle_XML.childNodes[1].childNodes[count].attributes.requiredLevel;
      tempMovesArray[count] = _loc3_;
      if(level >= _loc5_ || templevel == _loc5_)
      {
         moveArray[_loc3_] = new SkateMove(_loc8_,_loc3_,_loc6_,_loc7_,_loc5_);
         moveArray[_loc3_].localizeWord = trickObj["t" + Number(count + 1)];
         if(_root.level != 0)
         {
            movesScreen["moves_" + Number(count + 1)].text = moveArray[_loc3_].localizeWord;
            A_ParseQuad(_loc3_,count + 1);
         }
         _root.movesScreen["arrows_" + Number(count + 1)]._visible = true;
      }
      if(movesScreen["arrows_" + Number(count + 1)]._visible == true)
      {
         _global.sumofvisible++;
      }
      if(level == _loc5_)
      {
         _root.movesScreen["moves_" + Number(count + 1)].textColor = 16763955;
      }
      moveArray[_loc3_].counterRepeats = 0;
      count++;
   }
}
function decodeLevel(theNum)
{
   movesScreen.training_btn.onRelease = function()
   {
      _root.templevel = _root.level;
      A_TrainingMode();
   };
   if(theNum == 0)
   {
      startvelocity = -30;
      level = 0;
   }
   if(theNum != 0)
   {
      startvelocity = 0;
   }
   loadPuzzleValue();
   levelName = levelArray[theNum].attributes.name;
   levelStory = roundObj["r" + (theNum - 1)];
   levelTitle = levelArray[theNum].attributes.levelTitle;
   downturn = levelArray[theNum].attributes.downturn;
   _global.audienceForgiveness = levelArray[theNum].attributes.audienceForgiveness;
   levelTime = Number(levelArray[theNum].attributes.levelTime);
   levelPoints = Number(levelArray[theNum].attributes.levelPoints);
   bkgMc.bkg.removeMovieClip();
   if(levelArray[theNum].attributes.bkg != "none")
   {
      bkgMc.createEmptyMovieClip("bkg",5);
      bkgMc.bkg.attachMovie("bg1","bg1",this.getNextHighestDepth());
      lowestBkg.gotoAndStop(level);
   }
}
function A_ParseQuad(stringToParse, num)
{
   var _loc2_ = 0;
   var _loc4_ = new Array();
   _loc4_.length = 0;
   var _loc5_ = 0;
   while(_loc5_ < stringToParse.length)
   {
      if(stringToParse.charAt(_loc5_) == "_")
      {
         _loc2_ = _loc2_ + 1;
         if(stringToParse.charAt(_loc5_ + 1) == "u")
         {
            _loc4_[_loc2_] = "up";
         }
         if(stringToParse.charAt(_loc5_ + 1) == "d")
         {
            _loc4_[_loc2_] = "down";
         }
         if(stringToParse.charAt(_loc5_ + 1) == "l")
         {
            _loc4_[_loc2_] = "left";
         }
         if(stringToParse.charAt(_loc5_ + 1) == "r")
         {
            _loc4_[_loc2_] = "right";
         }
         if(stringToParse.substring(_loc5_ + 1,_loc5_ + 3) == "cl")
         {
            _loc4_[_loc2_] = "clockwise";
         }
         if(stringToParse.substring(_loc5_ + 1,_loc5_ + 3) == "co")
         {
            _loc4_[_loc2_] = "counterclockwise";
         }
      }
      _loc5_ = _loc5_ + 1;
   }
   _loc5_ = 1;
   while(_loc5_ < _loc2_ + 1)
   {
      _root.movesScreen["arrows_" + num]["ar" + _loc5_].gotoAndStop(_loc4_[_loc5_]);
      _loc5_ = _loc5_ + 1;
   }
   _loc5_ = _loc2_ + 1;
   while(_loc5_ < 14)
   {
      _root.movesScreen["arrows_" + num]["ar" + _loc5_]._visible = false;
      _loc5_ = _loc5_ + 1;
   }
   _root.movesScreen["arrows_" + num].thisstring = stringToParse;
}
function A_ControlPoints(trickScore)
{
   _global.airscorecounter;
}
function A_ClearArray()
{
   var _loc1_ = 0;
   while(_loc1_ < 30)
   {
      moveArray[tempMovesArray[_loc1_]].counterRepeats = 0;
      _loc1_ = _loc1_ + 1;
   }
}
function A_TrainingMode()
{
   decodeLevel(0);
   _root.movesScreen._y = -700;
   eval("_root.musicLoop" + _root.level).start(0,999);
   _root.gotoAndStop("fightFrame");
}
function A_InitialTrainingArrow()
{
   i = 1;
   while(i < 50)
   {
      if(movesScreen["arrows_" + i]._visible && movesScreen["arrows_" + Number(i - 1)]._visible == false)
      {
         _global.firstChar = i;
      }
      if(movesScreen.arrows_1._visible)
      {
         _global.firstChar = 1;
      }
      if(movesScreen["arrows_" + i]._visible && movesScreen["arrows_" + Number(i + 1)]._visible == false)
      {
         _global.lastChar = i;
      }
      i++;
   }
   _global.currentChar = _global.firstChar;
   var i = 0;
   _global.totalArrows = 0;
   i = 1;
   while(i < 20)
   {
      if(_root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + i]._visible == true)
      {
         _global.totalArrows++;
      }
      trainingarrows["ar" + i].gotoAndStop(_root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + i]._currentframe);
      trainingarrows["ar" + i]._visible = _root.movesScreen["arrows_" + Number(_global.currentChar)]["ar" + i]._visible;
      i++;
   }
   _root.trainingtrick = _root.movesScreen["moves_" + Number(_global.currentChar)].text;
   if(_global.currentChar < _global.lastChar)
   {
      _global.currentChar++;
   }
   else
   {
      _global.currentChar = _global.firstChar;
   }
   trainingarrows._x = 700 - 30 * _global.totalArrows;
}
function initHero()
{
   delete game_obj._initialTurnHead;
   inAirBln = false;
   heroAction = "rest";
   blnHeroFell = false;
   heroPlay();
   halfPipe.heroMc.herov.gotoAndPlay(2);
   halfPipe.heroMc.gotoAndStop("restFrame");
   halfPipe.heroMc.herov.gotoAndPlay(2);
   hero = new HeroClass(this,halfPipe.heroMc,"tom",rightCenterLoc + radius,0,startvelocity,-90);
   hero.setPosition();
   setupBoard();
}
function letsGo()
{
   A_StopEnergyMode();
   A_ClearArray();
   halfPipe.heroMc.herov.gotoAndPlay(2);
   scoremeter.gotoAndStop("red");
   heroAction = "rest";
   if(!blnPauseOn)
   {
      blnGameOn = true;
   }
   startSpotting();
   game_obj._fallen = false;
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
   movesScreen.training_btn._visible = false;
   _root.blnMouseDown = false;
   currentpoints = 0;
   friction = startingFriction;
   readySkateMc.gotoAndPlay(1);
}
function doAction(myAction)
{
   var _loc1_;
   if(heroAction == myAction.myRequiredState)
   {
      currentTrick = myAction;
      heroAction = currentTrick.myName;
      halfPipe.heroMc.gotoAndPlay(currentTrick.myName + "Frame");
      _loc1_ = smartRandom(0,4);
      sndTrick_arr[_loc1_].start();
   }
}
function addHangPoints()
{
   addPoints(currentTrick.myPointValue);
}
function addPoints(num)
{
   _root.livesCounter.gotoAndStop(4 - lives);
}
function controlMouseMovement()
{
   if(inAirBln)
   {
      vYInstant = 0;
      vXInstant = 0;
      if(blnMouseDown || key_obj._trickReady)
      {
         if(key_obj._arrow == 0 && getMouseQuad() == 0)
         {
            return undefined;
         }
         myQuadNow = getMouseQuad();
         if(getMouseQuad() == 0)
         {
            myQuadNow = key_obj._arrow;
         }
         if(myQuadNow != myQuad || key_obj._trickReady && false)
         {
            myQuad = myQuadNow;
            if(myQuad != 0)
            {
               tiu.start();
               trickString += "_" + quadNameArr[myQuad];
               tempTrickString += "_" + quadNameArr[myQuad];
               arrows3_arr.push(quadNameArr[myQuad]);
               if(tempTrickString == "_right_down_left_up_right" || tempTrickString == "_down_left_up_right_down" || tempTrickString == "_left_up_right_down_left" || tempTrickString == "_up_right_down_left_up")
               {
                  tempTrickString = "";
                  arrows3_arr.length = 0;
                  containerTrickString += "_clockwise";
                  arrows2_arr.push("clockwise");
               }
               if(tempTrickString == "_right_up_left_down_right" || tempTrickString == "_down_right_up_left_down" || tempTrickString == "_left_down_right_up_left" || tempTrickString == "_up_left_down_right_up")
               {
                  tempTrickString = "";
                  arrows3_arr.length = 0;
                  containerTrickString += "_counterclockwise";
                  arrows2_arr.push("counterclockwise");
               }
               newArr = arrows2_arr.concat(arrows3_arr);
               if(newArr.length == 5 && newArr[0] == "clockwise")
               {
                  if(tempTrickString == "_right_down_left_up" || tempTrickString == "_down_left_up_right" || tempTrickString == "_left_up_right_down" || tempTrickString == "_up_right_down_left")
                  {
                     newArr.length = 0;
                     newArr.push("clockwise");
                     newArr.push("clockwise");
                  }
               }
               whatmousemove++;
               A_ControlArrow();
            }
         }
      }
   }
   else if(!blnMouseDown && key_obj._rightKeyDown == key_obj._leftKeyDown && blnGameOn)
   {
      vXInstant = (currentSpotX - oldSpotX) / (vDamperInstant + hero.myMovementVector.velocity * (hero.myMovementVector.velocity / maxPowerDamper));
      vYInstant = (currentSpotY - oldSpotY) / (vDamperInstant + hero.myMovementVector.velocity * (hero.myMovementVector.velocity / maxPowerDamper));
      oldSpotX = currentSpotX;
      oldSpotY = currentSpotY;
   }
}
function calculateNewPosition()
{
   if(hero.myMovementVector.xLoc > 0 && !game_obj._fallen)
   {
      hero.heroMc_stg._xscale = 100;
      if(game_obj._initialTurnHead == undefined)
      {
         hero.heroMc_stg._xscale = -100;
      }
   }
   if(hero.myMovementVector.xLoc <= 0 && !game_obj._fallen)
   {
      hero.heroMc_stg._xscale = -100;
      game_obj._initialTurnHead = true;
   }
   hero.myMovementVector.doNextStep();
   if(hero.myMovementVector.yLoc >= 0)
   {
      if(inAirBln)
      {
         checkLanding();
         inAirBln = false;
      }
      hero.myMovementVector.velocity -= getSign(hero.myMovementVector.velocity) * friction;
      if(hero.myMovementVector.xLoc > rightCenterLoc)
      {
         nX = hero.myMovementVector.xLoc - rightCenterLoc;
         nY = hero.myMovementVector.yLoc;
         angleR = Math.atan(nX / nY);
         hero.myMovementVector.xLoc = rightCenterLoc + Math.sin(angleR) * radius;
         hero.myMovementVector.angleD = -1 * (57.29577951308232 * angleR);
         hero.myMovementVector.angleR = -1 * angleR;
      }
      else if(hero.myMovementVector.xLoc < leftCenterLoc)
      {
         nX = hero.myMovementVector.xLoc - leftCenterLoc;
         nY = hero.myMovementVector.yLoc;
         angleR = Math.atan(nX / nY);
         hero.myMovementVector.xLoc = leftCenterLoc + Math.sin(angleR) * radius;
         hero.myMovementVector.angleD = -1 * (57.29577951308232 * angleR);
         hero.myMovementVector.angleR = -1 * angleR;
      }
      else
      {
         setAngle(0);
         hero.myMovementVector.yLoc = radius;
      }
   }
   else
   {
      if(inAirBln == false)
      {
         inAirBln = true;
      }
      if(hero.myMovementVector.xLoc > 0)
      {
         hero.myMovementVector.xLoc = radius + rightCenterLoc;
         hero.myMovementVector.setAngle(-90);
      }
      else
      {
         hero.myMovementVector.xLoc = leftCenterLoc - radius;
         hero.myMovementVector.setAngle(90);
      }
   }
   var _loc1_ = Math.sin(hero.myMovementVector.angleR);
   hero.myMovementVector.velocity += _loc1_ * gravity;
   if(hero.myMovementVector.velocity > terminalVelocity)
   {
      hero.myMovementVector.velocity -= tvDamping;
   }
   else if(hero.myMovementVector.velocity < -1 * terminalVelocity)
   {
      hero.myMovementVector.velocity += tvDamping;
   }
   hero.myMovementVector.velocity += (1 - _loc1_) * vXInstant;
   hero.myMovementVector.velocity += _loc1_ * vYInstant;
   hero.setPosition();
   if(key_obj._leftKeyDown)
   {
      hero.myMovementVector.velocity -= 0.3;
   }
   if(key_obj._rightKeyDown)
   {
      hero.myMovementVector.velocity += 0.3;
   }
   heightFt = Math.floor((-1 * hero.myMovementVector.yLoc + radius) / pxlPerFt);
}
function calculateMove()
{
   releaseSpotX = _xmouse;
   releaseSpotY = _ymouse;
   dX = releaseSpotX - startSpotX;
   dY = releaseSpotY - startSpotY;
   if(tempTrickString == "_right_down_left_up" && containerTrickString == "_clockwise")
   {
      tempTrickString = "_clockwise";
   }
   if(tempTrickString == "_down_left_up_right" && containerTrickString == "_clockwise")
   {
      tempTrickString = "_clockwise";
   }
   if(tempTrickString == "_left_up_right_down" && containerTrickString == "_clockwise")
   {
      tempTrickString = "_clockwise";
   }
   if(tempTrickString == "_up_right_down_left" && containerTrickString == "_clockwise")
   {
      tempTrickString = "_clockwise";
   }
   if(moveArray[containerTrickString + tempTrickString] != undefined)
   {
      doAction(moveArray[containerTrickString + tempTrickString]);
   }
}
function resetTrick()
{
   arrows2_arr.length = 0;
   arrows3_arr.length = 0;
   key_obj._arrow = 0;
   A_ResetArrow();
   trickString = "";
   containerTrickString = "";
   tempTrickString = "";
   myQuad = 0;
   myQuadNow = 0;
}
function getMouseQuad()
{
   if(currentSpotY + pixelSpace < startSpotY)
   {
      return 1;
   }
   if(currentSpotX - pixelSpace > startSpotX)
   {
      return 2;
   }
   if(currentSpotY - pixelSpace > startSpotY)
   {
      return 3;
   }
   if(currentSpotX + pixelSpace < startSpotX)
   {
      return 4;
   }
   return 0;
}
function completedTrick()
{
   var _loc2_ = currentpoints;
   if(currentTrick.myMoveList == trainingarrows.thisstring)
   {
      currentpoints += currentTrick.myPointValue;
      tempcounter = 0;
      effectClearText(_root.bonusTextEffect.txt,"Bonus Trick +" + currentTrick.myPointValue + "  points",18,"lat");
   }
   effectClearText(_root.textEffect.txt,currentTrick.myName,20,"lat");
   trickscompleted++;
   currentpoints += Math.floor(currentTrick.myPointValue / (1 + moveArray[currentTrick.myMoveList].counterRepeats * (2 - audienceForgiveness))) * trickscompleted;
   effectClearText(_root.popText.txt,currentpoints - _loc2_,25,"num");
   moveArray[currentTrick.myMoveList].counterRepeats++;
   heroAction = "rest";
   hero.heroMc_stg.gotoAndStop("restFrame");
}
function checkLanding()
{
   A_ResetArrow();
   resetTrick();
   _root.blnMouseDown = false;
   _root.calculateMove();
   _root.startSpotX = _xmouse;
   _root.startSpotY = _ymouse;
   _root.cursor.gotoAndPlay("punchFrame");
   trickscompleted = 0;
   if(heroAction != "rest" && !game_obj._fallen)
   {
      friction = Math.abs(hero.myMovementVector.velocity) / 20;
      hero.heroMc_stg.gotoAndPlay("fallenFrame");
      game_obj._fallen = true;
      wipeOut.start();
   }
   else
   {
      game_obj._fallen = false;
   }
}
function heroFell()
{
   currentpoints = 0;
   blnHeroFell = true;
   if(lives <= 1)
   {
      displayMsg("",60,"_root.gameOver");
      stdDisplayMsg.redOut.gotoAndPlay("redOutFrame");
      loseSound.start();
      lives--;
      livesCounter.gotoAndStop(4 - lives);
   }
   else
   {
      displayMsg(_root.msgWipeOut,60,"_root.startNewRound");
      stdDisplayMsg.redOut.gotoAndPlay("greyOutFrame");
      _root.halfPipe.heroMc.gotoAndStop("getupFrame");
      heroKoSound.start();
      if(level != 0)
      {
         lives--;
         livesCounter.gotoAndStop(4 - lives);
      }
   }
}
function endLevel()
{
   trace("END OF LEVEL END OF LEVEL");
   points += currentpoints;
   bkgMc.removeMovieClip(bkg);
   gotoAndStop("playGameFrame");
}
function gameOver()
{
   halfPipe.heroMc.stop();
   trace("GAME OVER " + lives);
   trace("GAME OVER " + lastLevel);
   trace("GAME OVER " + currentpoints);
   blnGameOn = false;
   movesScreen.training_btn._visible = true;
   if(currentpoints < levelPoints && lives >= 1)
   {
      lives--;
      livesCounter.gotoAndStop(4 - lives);
   }
   if(level == lastLevel && lives >= 1 && currentpoints >= levelPoints)
   {
      _root.points += currentpoints;
      blnGameOn = false;
      removeClips();
      displayMsg(_root.msgYouWin,30,"_root.goToEnd");
      heroKoSound.start();
      return undefined;
   }
   if(level != lastLevel && lives >= 1 && currentpoints >= levelPoints)
   {
      winSound.start();
      Mouse.show();
      trace(_root.msgSweetAir);
      if(level == 1)
      {
         displayMsg(_root.msgSweetAir,30,"_root.endLevel");
      }
      else
      {
         displayMsg(_root.msgTotalRipper,30,"_root.endLevel");
      }
      stdDisplayMsg.redOut.gotoAndPlay("blackOutFrame");
      return undefined;
   }
   if(lives == 0)
   {
      blnGameOn = false;
      removeClips();
      currentpoints = 0;
      gotoAndStop("gameOverFrame");
      heroKoSound.start();
      return undefined;
   }
   if(currentpoints < levelPoints && lives > 0)
   {
      displayMsg(_root.msgTimesUp,60,"_root.startNewRound");
      stdDisplayMsg.redOut.gotoAndPlay("greyOutFrame");
      currentpoints = 0;
   }
}
function A_RemoveClips()
{
}
function getSign(num)
{
   if(num == 0)
   {
      return 0;
   }
   return num / Math.abs(num);
}
function pauseFunction()
{
   game_obj._paused = true;
   blnGameOn = false;
   blnPauseOn = true;
   if(halfPipe.heroMc._currentframe == 1)
   {
      blnHeroStopped = false;
   }
   else
   {
      halfPipe.heroMc.stop();
      blnHeroStopped = true;
   }
}
function unpauseFunction()
{
   game_obj._paused = false;
   Mouse.hide();
   blnGameOn = true;
   blnPauseOn = false;
   if(blnHeroStopped == true)
   {
      halfPipe.heroMc.play();
   }
}
function gamePause(__flag)
{
   if(__flag)
   {
      pauseFunction();
   }
   if(!__flag && game_obj._gameReady && !backPopWindow._visible)
   {
      unpauseFunction();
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
   blnPauseOn = false;
   _root.okButtonAction = _root.btnActionHolder;
}
function pauseMessageOk()
{
   clickSound.start();
   blnGameOn = true;
   blnGamePaused = false;
   blnPauseOn = false;
   _root.okButtonAction = _root.btnActionHolder;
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
   mcClickField.onMouseDown = function()
   {
      if(blnGameOn && !blnMouseDown)
      {
         blnMouseDown = true;
         startSpotX = _xmouse;
         startSpotY = _ymouse;
         pressTime = my_date.getTime();
         cursor.gotoAndStop("punchFrame");
         _root.splashScreen.attachMovie("cursorSplash","CS" + _root.numSplashes,_root.numSplashes);
         eval("_root.splashScreen.CS" + _root.numSplashes)._x = _root._xmouse;
         eval("_root.splashScreen.CS" + _root.numSplashes)._y = _root._ymouse;
         _root.numSplashes++;
         resetTrick();
      }
   };
   mcClickField.onMouseUp = function()
   {
      if(_root.blnGameOn && _root.blnMouseDown)
      {
         _root.blnMouseDown = false;
         _root.calculateMove();
         _root.startSpotX = _xmouse;
         _root.startSpotY = _ymouse;
         _root.cursor.gotoAndPlay("punchFrame");
         resetTrick();
      }
   };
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
   userVars.data.points = highestPoints;
   userVars.data.userVars.flush();
   saveAndLoad();
}
function saveUserData()
{
   userVars.data.points = highestPoints;
   userVars.data.userVars.flush();
}
function loadUserData()
{
   highestPoints = Number(userVars.data.points);
}
function displayMsg(myMsg, myTime, myFunction)
{
   stdDisplayMsg.myMsg = myMsg;
   stdDisplayMsg.myTime = myTime;
   stdDisplayMsg.myFunction = myFunction;
   stdDisplayMsg.gotoAndPlay(2);
}
function runTimer()
{
   if(_root.blnGameOn && !game_obj._fallen)
   {
      if(timer > timeWarningAt && timer - 0.03333333333333333 < timeWarningAt)
      {
         clockSound.start();
      }
      _root.timer -= 0.03333333333333333;
   }
   var _loc2_;
   if(_root.timer >= 0)
   {
      _root.clock.text = Math.floor(_root.timer / 60);
      _root.clock.text += ":";
      _loc2_ = String(Math.floor(_root.timer % 60));
      if(_loc2_.length == 1)
      {
         _loc2_ = "0" + _loc2_;
      }
      _root.clock.text += _loc2_;
   }
   else if(_root.blnGameOn)
   {
      gameOver();
   }
}
function goToEnd()
{
   _root.gotoAndStop("gameOverFrame");
}
var tempMovesArray = new Array();
var trickscompleted = 0;
