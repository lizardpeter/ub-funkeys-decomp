function initMovement(blnMatrixMode)
{
   blnCheckGoal = false;
   hitState = "fly";
   arcRender(gameField.ball);
   centerZ = gameField.ball.z;
   floorY = 300;
}
function arcRender(obj)
{
   obj.z = viewDist * (startWidth * scaleCorrection) / centerWidth - viewDist;
   viewK = obj.z / viewDist + 1;
   var _loc5_ = 400;
   var _loc6_ = 280;
   var _loc3_ = (_loc5_ - renderHorCenter) * viewK;
   var _loc2_ = (_loc6_ - renderVertCenter) * viewK;
   obj.x = _loc3_;
   obj.y = _loc2_;
   var _loc4_ = 0.2;
   obj.VX = obj.vX * viewK * 1.7;
   obj.VY = obj.vY * viewK * _loc4_;
   obj.VZ = (- obj.vZ) * 2;
   CLogger.trace("arcRender: " + obj.VX + "  " + obj.VY + "  " + obj.VZ);
}
function render(obj)
{
   var _loc2_ = obj.z / viewDist + 1;
   var _loc4_ = obj.x / _loc2_;
   obj._x = renderHorCenter + _loc4_;
   var _loc3_ = obj.y / _loc2_;
   obj._y = renderVertCenter + _loc3_;
   obj._width = startWidth * scaleCorrection / _loc2_;
   obj._height = obj._width;
}
function casJumping()
{
   CLogger.trace("SOCCER :: casJumping");
   if(gameType == "multi")
   {
      switch(Cas.nAnimType.toString())
      {
         case "0":
            Cas.gotoAndPlay("upHandsFrame");
            break;
         case "1":
            Cas.gotoAndPlay("downHandsFrame");
            break;
         case "2":
            if(Cas.nDirection == 0)
            {
               Cas.gotoAndPlay("jumpLeft9_mc");
            }
            else
            {
               Cas.gotoAndPlay("jumpRight9_mc");
            }
            break;
         case "3":
            if(Cas.nDirection == 0)
            {
               Cas.gotoAndPlay("jumpLeftFrame");
            }
            else
            {
               Cas.gotoAndPlay("jumpRightFrame");
            }
            break;
         case "4":
            if(Cas.nDirection == 0)
            {
               Cas.gotoAndPlay("jumpLeftMiddle_mc");
            }
            else
            {
               Cas.gotoAndPlay("jumpRightMiddle_mc");
            }
      }
   }
   else if(jumpDirectionTemp == "jumpRightFrame")
   {
      Cas.gotoAndPlay("jumpRightFrame");
   }
   else
   {
      Cas.gotoAndPlay("jumpLeftFrame");
   }
}
function stopCassilas()
{
   clearInterval(intervalCas);
}
function startHenry()
{
   clearInterval(intervalHen);
   _root.kicker.gotoAndStop(2);
   _root.mcPower.gotoAndStop(2);
}
function init()
{
   timer = 120;
   points = 0;
   resolveTime = 0;
   pointsMe = 0;
   pointsYou = 0;
   totalPointsMe = 0;
   totalPointsYou = 0;
   totalPoints = 0;
   level = 1;
   bonusPower = 0;
   bonusSpin = 0;
   bonusGoalie = 0;
   numBlockers = 0;
   blnShooting = true;
   blnBallOnTop = true;
   blnGameOver = false;
   gameBoard = new Array(numRows);
   croudSnd.start(0,999);
   blnFirstSave = true;
   if(_root.blnPracticeSave)
   {
      deleteMcNotCas();
   }
   else
   {
      deleteMcNotHenry();
   }
}
function initSounds()
{
   Ball_Blocked = new Sound(soundController);
   Ball_Blocked.attachSound("Ball_Blocked");
   Ball_Kick = new Sound(soundController);
   Ball_Kick.attachSound("Ball_Kick");
   Button_Rollover = new Sound(soundController);
   Button_Rollover.attachSound("Button_Rollover");
   Goal_Scored = new Sound(soundController);
   Goal_Scored.attachSound("Goal_Scored");
   Miss_Kick = new Sound(soundController);
   Miss_Kick.attachSound("Miss_Kick");
   Time_Running_Out = new Sound(soundController);
   Time_Running_Out.attachSound("Time_Running_Out");
}
function deleteMcNotCas()
{
   trace("[deleteMcNotCas]");
   kickLeft.removeMovieClip();
   kickRight.removeMovieClip();
   mouseTarget1.removeMovieClip();
   mouseTarget.removeMovieClip();
   mouseSpinTarget.removeMovieClip();
}
function deleteMcNotHenry()
{
   backGround.backGround.enemyKicker_mc.removeMovieClip();
}
function startNewLevel()
{
   trace("[startNewLevel]");
   numBlockers = level;
   if(blnPracticeSave)
   {
      blnShooting = false;
   }
   else
   {
      blnShooting = true;
   }
   shotsLeft = totalShotsPerMatch;
   points = 0;
   pointsYou = 0;
   pointsMe = 0;
   timer = 120;
   msgTxt = "Choose a skill to upgrade.";
   if(level == numRounds)
   {
      msgTitle = "Final Round!";
   }
   else
   {
      msgTitle = "ROUND " + level + " of 4\nBeat your opponent to get to the next round.";
   }
   if(radicaPlayAgain)
   {
      return undefined;
   }
   if(blnPracticeKick || blnPracticeSave)
   {
      countDown._visible = true;
      countDown.gotoAndPlay(2);
   }
   else
   {
      chooseBonusBoard.gotoAndPlay(2);
      hiderMov._visible = false;
   }
}
function startNewRound()
{
   if(gameType == "single")
   {
      if(roundNumber + 1 > numberAllRound)
      {
         gameOver();
         return undefined;
      }
   }
   frameMc.btn_help.enabled = true;
   delete casMustSaveLowBall;
   delete Cas.nResult;
   delete Cas.nAnimType;
   delete Cas.nXPos;
   delete Cas.nDirection;
   _root.connectLost = false;
   bBsReseived = false;
   _root.CasStop = false;
   isXMLSPSend = false;
   Cas.Direction = undefined;
   Cas.xPos = undefined;
   Cas.animationType = undefined;
   pow.text = numberAllRound - roundNumber;
   Cas.jumped = false;
   helpRadicaIsShown = false;
   delete backGround.backGround.enemyKicker_mc.moveDirection;
   delete backGround.backGround.cas.moveDirection;
   roundNumber++;
   if(roundNumber > numberAllRound && gameOverReceived)
   {
      gameOver();
      return undefined;
   }
   CLogger.trace("SOCCER :: roundNumber " + roundNumber);
   var _loc2_ = roundNumber > 5 ? roundNumber - 5 : roundNumber;
   frameMc.cloud_mc.gotoAndStop(_loc2_);
   if(!blnPracticeSave)
   {
      _root.kicker.gotoAndStop(1);
      mouseTarget._visible = false;
      mouseTarget1.gotoAndStop(1);
      _root.Cas._visible = false;
      _root.matrixListener = false;
      _root.matrixPause = false;
      _root.matrixPause1 = false;
      Net._visible = false;
      Net2._visible = false;
      goalBar._visible = false;
      back._visible = false;
      gameField.ball.removeMovieClip();
      backGround.backGround.metka1._visible = false;
      backGround.backGround.metka._visible = true;
      backGround.gotoAndStop(1);
      backGround.backGround.gotoAndStop(1);
      if(_root.usedLeg == "left")
      {
         kickRight._visible = false;
         kickLeft._visible = true;
         kickLeft.gotoAndStop(4);
         kickLeft.henry.gotoAndStop("step");
         _root.kicker = kickLeft;
         kickLeft._x = 300;
         indexLeft = -60;
         indexRight = -50;
      }
      else if(_root.usedLeg == "right")
      {
         kickRight._visible = true;
         kickLeft._visible = false;
         kickRight.gotoAndStop(4);
         kickRight.henry.gotoAndStop("step");
         _root.kicker = kickRight;
         kickRight._x = 340;
         indexLeft = 50;
         indexRight = 60;
      }
      if(blnSound)
      {
         _root.kick1Sound.setVolume(100);
         _root.kick2Sound.setVolume(100);
         _root.kick3Sound.setVolume(100);
      }
   }
   else
   {
      _root.Cas._visible = true;
      _root.matrixListener = false;
      _root.matrixPause = false;
      _root.matrixPause1 = false;
      mouseSpinTarget._visible = false;
      backGround.backGround.goal._visible = false;
      backGround.backGround.cas._visible = false;
      backGround.backGround.Net._visible = false;
      backGround.backGround.metka1._visible = true;
      backGround.backGround.metka._visible = false;
      backGround.backGround.CasAttr._visible = false;
      Net._visible = true;
      Net2._visible = true;
      goalBar._visible = true;
      back._visible = true;
      gameField.ball.removeMovieClip();
      backGround.gotoAndStop(1);
      kickRight._visible = false;
      kickLeft._visible = false;
      bJumping = false;
      backGround.backGround.enemyKicker_mc.gotoAndStop(1);
      if(blnSound)
      {
         _root.kick1Sound.setVolume(40);
         _root.kick2Sound.setVolume(40);
         _root.kick3Sound.setVolume(40);
      }
   }
   _root.ontowBall2Stage = boxScale / 800;
   var _loc3_;
   if(shotsLeft <= 0)
   {
      if(points == 0)
      {
         action = "over";
         msgTxt = "You are tied at " + pointsMe + "\nOVERTIME: Take another shot.";
         levelMsg.gotoAndPlay(2);
      }
      else
      {
         matchOver();
      }
   }
   else
   {
      if(!blnPracticeKick && !blnPracticeSave)
      {
         shotsLeft--;
      }
      powerModifier = 1;
      pb.boot._y = 0;
      if(level == numRounds)
      {
         leapScaler = 11;
      }
      else
      {
         leapScaler = 11 + g_fGetRandomValue(8 - level * 2) - g_fGetRandomValue(8 - level * 2);
      }
      leapOffset = 0.5;
      _loc3_ = random(1000) / 1000;
      trace("ballStartX " + ballStartX);
      trace(mouseSpinTarget._x);
      mouseSpinTarget._y = ballStartY - 55;
      mcPower._x = ballStartX;
      mcPower._y = ballStartY;
      trace(mouseSpinTarget._x);
      sHUD.powerMax.gotoAndStop(Math.floor(normPowerFrames + 2 * bonusPower));
      blnCaughtBall = false;
      blnBouncedBall = false;
      if(blnShooting)
      {
         goal.gotoAndStop("redGoalie");
      }
      else
      {
         goal.gotoAndStop("blueGoalie");
      }
      Cas.gotoAndStop("readyFrame");
      _root.gameField.ball.ball.gotoAndStop(1);
      aYHolder = 0;
      aZHolder = 0;
      aXHolder = 0;
      blnBallOverGoal = true;
      blnBallOnTop = true;
      blnPassedBlockers = false;
      gameField.swapDepths(gameField.currDepth);
      if(_root.gameField.getDepth() > Cas.getDepth())
      {
         trace("_root.gameField.getDepth() > Cas.getDepth()");
         Cas.swapDepths(gameField);
      }
      blnGameOn = false;
      goal.golie._x = goal.goalBar._width / 2 - golieWidth;
      if(blnPracticeKick)
      {
         goal.golie._x = 10000;
      }
      decodeLevel(level);
      blnGameOn = true;
   }
   backGround.backGround.cas._x = 600;
   Cas._x = 460;
}
function doKickActionTesting(powXML)
{
   trace("pm" + _root.powerModifier);
   Ball_Kick.start();
   if(powXML)
   {
      if(powXML < 7)
      {
         gameField.ball._x = gameField.ball.X = 10000;
         backGround.backGround.enemyKicker_mc.mcKickAnim.balll._visible = true;
         _root.casMustSaveLowBall = true;
         Cas._x = 460;
         cGamePlugin.sendBallSave("1","1",Cas._x,"0");
      }
      else
      {
         _root.initMovement(false);
         _root.action = "kick";
      }
      return undefined;
   }
   trace("action is now " + _root.action);
   if(_root.powerModifier < 8)
   {
      gameField.ball._x = gameField.ball.X = 10000;
      backGround.gotoAndStop("weakKickFrame");
   }
   else
   {
      _root.action = "kick";
   }
   trace("action is now " + _root.action);
}
function loadPuzzleValues()
{
   count = 0;
   while(count < puzzle_XML.firstChild.childNodes[0].childNodes.length)
   {
      levelArray[count] = puzzle_XML.firstChild.childNodes[0].childNodes[count].attributes.puzzle;
      count++;
   }
}
function decodeLevel(theNum)
{
   createGameBoard();
   setupBoard();
}
function createGameBoard()
{
   trace("[createGameBoard]");
   if(!blnPracticeSave)
   {
      var blockName = "ball";
      gameField.ball.removeMovieClip();
      gameField.attachMovie("sBall",blockName,countY * numColumns + countX);
      gameField.attachMovie("sBall","iBall",997,{_visible:false});
      gameField.attachMovie("sBall","iBall1",996,{_visible:false});
      gameField.ball._width = gameField.ball._height = boxScale;
      blockName = eval("gameField." + blockName);
      blockName.depth = 0;
      blockName.X = ballStartX;
      blockName.Y = ballStartY;
      blockName.Z = 0;
      blockName.vX = 0;
      blockName.vY = 0;
      blockName.vZ = 0;
      blockName.aX = 0;
      blockName.aY = 0;
      blockName.aZ = 0;
      blockName._y = blockName.Y;
      blockName._x = blockName.X;
   }
   else
   {
      backGround.backGround.enemyKicker_mc._x = 632;
      gameField.attachMovie("sBall","ball",countY * numColumns + countX,{_x:400,_y:280});
      var pt = {x:gameField.ball._x,y:gameField.ball._y};
      backGround.backGround.globalToLocal(pt);
      backGround.backGround.enemyKicker_mc.ballX = pt.x;
      backGround.backGround.enemyKicker_mc.ballY = pt.y;
      gameField.ball._width = gameField.ball._height = 41;
      var pt = {x:gameField.ball._x,y:gameField.ball._y};
      backGround.backGround.globalToLocal(pt);
      backGround.backGround.enemyKicker_mc.ballX = pt.x;
      backGround.backGround.enemyKicker_mc.ballY = pt.y;
   }
   mouseTarget1._x = blockName.X;
   blockName.realZ = 0;
   grasstufts._x = gameField.ball._x - 84;
   grasstufts._y = gameField.ball._y - 175;
}
function setupBoard()
{
   if(!blnShooting)
   {
   }
}
function doButtonPressed()
{
   trace("[doButtonPressed] action::" + action);
   if(action == "findPower")
   {
      return undefined;
   }
   var _loc8_;
   if(action == "posKicker")
   {
      _root.kicker = kickLeft;
      angleX = mouseTarget._x;
      angleY = mouseTarget._y;
      action = "findPower";
      _root.kicker.gotoAndStop(2);
      _root.mcPower.gotoAndStop(2);
      _loc8_ = (kicker._x - 185) / 3.9;
      cGamePlugin.sendMoving(0,_loc8_);
      _root.kickRight.step = (_root.kicker._x + 60 - 400) / 40;
      _root.kickLeft.step = (_root.kickLeft._x + 50 - 400) / 40;
      _root.mcMover.onEnterFrame = null;
      _root.mcMover.removeMovieClip();
      return undefined;
   }
   var _loc4_;
   var _loc7_;
   var _loc3_;
   var _loc6_;
   var _loc2_;
   var _loc9_;
   if(blnGameOn)
   {
      if(action == "angle")
      {
         action = "power";
         angleX = _xmouse;
         angleY = _ymouse;
         _root.kicker.gotoAndStop(2);
         _root.mcPower.gotoAndStop(2);
         _root.kickRight.step = (_root.kicker._x + 60 - 320) / 40;
         _root.kickLeft.step = (_root.kickLeft._x + 50 - 400) / 35;
      }
      else if(action == "spin")
      {
         action = "power";
         gotoAndStop("choosePowerFrame");
         play();
         powerModifier = 1;
         _root.kicker.gotoAndStop(2);
         mcPower.gotoAndStop(2);
      }
      else if(action == "power")
      {
         frameMc.btn_help.enabled = false;
         sHUD._x = -400;
         sHUD._y = -400;
         gameField.ball.vXInitial = 0.2987012987;
         gameField.ball.vYInitial = -20;
         gameField.ball.vZInitial = 67.1;
         gameField.ball.aXInitial = 0;
         gameField.ball.aYInitial = 0.6;
         if(angleX < 400)
         {
            angleX -= (400 - angleX) / 3;
         }
         if(angleX > 400)
         {
            angleX += (angleX - 400) / 3;
         }
         gameField.ball.vZ = minPowerZ + bonusPower * 5 + powerModifier * powerModifierMultiplyer / (1 + _ymouse * _ymouse * ymousePowerModifier);
         gameField.ball.vX = calculateAngle(gameField.ball.vZ,angleX,gameField.ball._x);
         gameField.ball.aX = Number(aXHolder) * ((powerModifier + bonusSpin * 4) * aXPowerEffect);
         gameField.ball.vY = calculateAngle(gameField.ball.vZ,angleY,gameField.ball._y) - powerModifier;
         gameField.ball.vY = -27 - (-27 - gameField.ball.vY) * 4;
         CLogger.trace("SOCCER :: gameField.ball.vY " + gameField.ball.vY);
         if(!isXMLSPSend)
         {
            _loc4_ = gameField.ball.vX.toString().split(".");
            _loc4_[1] = _loc4_[1].slice(0,3);
            if(_loc4_[1] == undefined)
            {
               _loc4_[1] = 0;
            }
            _loc7_ = _loc4_.join(".");
            _loc3_ = gameField.ball.vY.toString().split(".");
            _loc3_[1] = _loc3_[1].slice(0,3);
            if(_loc3_[1] == undefined)
            {
               _loc3_[1] = 0;
            }
            _loc6_ = _loc3_.join(".");
            _loc2_ = gameField.ball.vZ.toString().split(".");
            _loc2_[1] = _loc2_[1].slice(0,3);
            if(_loc2_[1] == undefined)
            {
               _loc2_[1] = 0;
            }
            _loc9_ = _loc2_.join(".");
            cGamePlugin.sendStrikeParameter(_loc7_,_loc6_,_loc9_,powerModifier);
            isXMLSPSend = true;
         }
         CLogger.trace("SOCCER :: gameField.ball.vY " + gameField.ball.vY + " aYHolder " + aYHolder);
         if(aYHolder > 0)
         {
            gameField.ball.aY = Number(gravity + aYHolder + bonusSpin / 10);
         }
         else
         {
            gameField.ball.aY = Number(gravity + aYHolder);
         }
         for(var _loc5_ in gameField.ball)
         {
            gameField.iBall[_loc5_] = gameField.ball[_loc5_];
            gameField.iBall1[_loc5_] = gameField.ball[_loc5_];
         }
         mouseTarget._x = 1000;
         mouseTarget1._x = 1000;
         mouseTarget.gotoAndStop(1);
         action = "waiting";
      }
      else if(action == "kick" && !blnShooting && !bJumping)
      {
         CLogger.trace("Soccer :: Click to save");
         bJumping = true;
         if(Cas._currentframe < 3)
         {
            if(_xmouse < Cas._x - 130)
            {
               if(_ymouse < 370)
               {
                  Cas.gotoAndPlay("jumpLeft9_mc");
                  Cas.animationType = 2;
               }
               else
               {
                  Cas.gotoAndPlay("jumpLeftFrame");
                  Cas.animationType = 3;
               }
               Cas.Direction = 0;
               Cas.xPos = Cas._x;
            }
            else if(_xmouse > Cas._x + 30)
            {
               if(_ymouse < 370)
               {
                  Cas.gotoAndPlay("jumpRight9_mc");
                  Cas.animationType = 2;
               }
               else
               {
                  Cas.gotoAndPlay("jumpRightFrame");
                  Cas.animationType = 3;
               }
               Cas.Direction = 1;
               Cas.xPos = Cas._x;
            }
            else if(_ymouse < 310)
            {
               Cas.gotoAndPlay("upHandsFrame");
               Cas.animationType = 0;
            }
            else if(_ymouse > 435)
            {
               Cas.gotoAndPlay("downHandsFrame");
               Cas.animationType = 1;
            }
         }
      }
   }
}
function doKickAnimation()
{
   trace("doKickAnimation");
   var _loc1_ = gameField.ball._x - 10;
   backGround.backGround.enemyKicker_mc.step = (backGround.backGround.enemyKicker_mc._x + 20 - backGround.backGround.enemyKicker_mc.ballX) / 40;
   backGround.backGround.enemyKicker_mc.gotoAndStop(3);
}
function calculateAngle(speed, endloc, startloc)
{
   var _loc2_ = (horizonZ - initialZ) / speed;
   var _loc1_ = (endloc - startloc) / _loc2_;
   return _loc1_;
}
function checkGoal()
{
   CLogger.trace("SOCCER :: [checkGoal] " + gameField.ball._x);
   var _loc5_ = new Object();
   var _loc1_ = -1;
   if(!blnPracticeSave && gameType == "multi")
   {
      switch(Cas.nResult.toString())
      {
         case "0":
            hitState = "outOfGoal";
            gameField.currDepth = gameField.getDepth();
            gameField.swapDepths(990);
            blnBallOverGoal = false;
            doMiss();
            break;
         case "1":
            hitState = "save";
            doSave();
            break;
         case "2":
            hitState = "goal";
            if(blnBallOverGoal)
            {
               blnBallOverGoal = false;
            }
            doGoal();
            break;
         case "3":
            hitState = "bounce";
            gameField.ball.VZ *= 0.2;
            doBounce();
      }
      return undefined;
   }
   if(gameField.ball._y < 100)
   {
      trace("baall is over goal");
      if(blnBallOverGoal)
      {
         hitState = "outOfGoal";
         gameField.currDepth = gameField.getDepth();
         gameField.swapDepths(990);
         blnBallOverGoal = false;
      }
      doMiss();
      _loc1_ = 0;
   }
   else if(gameField.ball._y < 180 && gameField.ball._y >= 100)
   {
      hitState = "bounce";
      gameField.ball.VZ *= 0.2;
      trace("bounce");
      doBounce();
      _loc1_ = 3;
   }
   else if(Cas.blockerBox.hitTest(gameField.ball.checkBall_mc))
   {
      hitState = "save";
      trace("saveSAVEsave");
      doSave();
      _loc1_ = 1;
   }
   else if(gameField.ball._x > 85 && gameField.ball._x < 730 && gameField.ball._y >= 350)
   {
      hitState = "goal";
      if(blnBallOverGoal)
      {
         blnBallOverGoal = false;
      }
      trace("goal");
      doGoal();
      _loc1_ = 2;
   }
   else if(gameField.ball._x > 120 && gameField.ball._x < 670 && gameField.ball._y < 350)
   {
      hitState = "goal";
      if(blnBallOverGoal)
      {
         blnBallOverGoal = false;
      }
      trace("goal");
      doGoal();
      _loc1_ = 2;
   }
   else
   {
      hitState = "bounce";
      gameField.ball.VZ *= 0.2;
      trace("bounce");
      doBounce();
      _loc1_ = 3;
   }
   var _loc3_;
   var _loc4_;
   var _loc2_;
   if(blnPracticeSave)
   {
      CLogger.trace("Soccer :: Cas.animationType " + Cas.animationType);
      _loc3_ = Cas.animationType != undefined ? Cas.animationType : "5";
      _loc4_ = Cas.xPos != undefined ? Cas.xPos : Cas._x;
      _loc2_ = Cas.Direction != undefined ? Cas.Direction : "";
      cGamePlugin.sendBallSave(_loc1_,_loc3_,_loc4_,_loc2_);
   }
}
function doGoal()
{
   trace("DOGOAL");
   Goal_Scored.start();
   henryScore++;
   if(gameType == "single" && blnPracticeSave)
   {
      opponentScore = henryScore;
   }
   if(gameType == "single" && !blnPracticeSave)
   {
      userScore = henryScore;
   }
   radicaShowScore();
   goalMsg.gotoAndPlay(2);
   gameField.ball.vZ = 0;
   gameField.ball.vX = 0;
   gameField.ball.aX = 0;
   gameField.ball.vY = 0;
   gameField.swapDepths(Cas);
   gameField.ball.ball.gotoAndStop(1);
   if(blnShooting)
   {
      if(!blnPracticeKick && !blnPracticeSave)
      {
         points++;
         pointsMe++;
         totalPointsMe++;
      }
   }
   else if(!blnPracticeKick && !blnPracticeSave)
   {
      points--;
      pointsYou++;
      totalPointsYou++;
   }
   goal.golie.golieFace.gotoAndStop("sadFrame");
}
function doSave()
{
   Ball_Blocked.start();
   blnCaughtBall = true;
   saveMsg.gotoAndPlay(2);
   _root.casScore++;
   if(gameType == "single" && blnPracticeSave)
   {
      userScore = casScore;
   }
   if(gameType == "single" && !blnPracticeSave)
   {
      opponentScore = casScore;
   }
   radicaShowScore();
   checkSave();
}
function doBounce()
{
   Miss_Kick.start();
   _root.casScore++;
   if(gameType == "single" && blnPracticeSave)
   {
      userScore = casScore;
   }
   if(gameType == "single" && !blnPracticeSave)
   {
      opponentScore = casScore;
   }
   radicaShowScore();
   missMsg.gotoAndPlay(2);
   gameField.ball.VZ *= -0.1;
   gameField.ball.aX = 0;
   gameField.ball.doBounce = true;
}
function doMiss()
{
   Miss_Kick.start();
   _root.casScore++;
   if(gameType == "single" && blnPracticeSave)
   {
      userScore = casScore;
   }
   if(gameType == "single" && !blnPracticeSave)
   {
      opponentScore = casScore;
   }
   radicaShowScore();
   missMsg.gotoAndPlay(2);
}
function doResolve()
{
   resolveTime = setTimeToResolve;
}
function radicaShowScore()
{
   if(!blnPracticeSave || gameType == "single")
   {
      opponentScoreShow = opponentScore;
      userScoreShow = userScore;
   }
}
function doEnemyShot(__x, __y, __z, __p)
{
   if(__x != undefined && __y != undefined && __z != undefined && gameType == "multi")
   {
      trace("__x = " + __x + "  __y = " + __y + "  __z = " + __z);
      gameField.ball.vZ = __z;
      gameField.ball.vX = __x;
      gameField.ball.vY = __y;
      _root.powerModifierXML = __p;
      gameField.ball.vX = - gameField.ball.vX;
      doKickAnimation();
      return undefined;
   }
   level = 3;
   if(random(2) == 1)
   {
      angleX = 500 + random(30) - 15;
   }
   else
   {
      angleX = 275 + random(30) - 15;
   }
   if(angleX > 470)
   {
      aXHolder = -1 * random(level / 10);
   }
   else if(angleX < 275)
   {
      aXHolder = random(level / 10);
   }
   else
   {
      aXHolder = random(level) / 10 - random(level / 10);
   }
   angleY = 200 + random(200);
   aYHolder = random(10) / 500 - 0.01 + level / 50;
   powerModifier = 20 + random(11);
   gameField.ball.vZ = 40 + random(20);
   gameField.ball.vX = random(60) / 10 - 3;
   gameField.ball.vY = - random(26);
   gameField.ball.aX = Number(aXHolder) * (powerModifier * aXPowerEffect);
   gameField.ball.aY = Number(gravity + aYHolder);
   _root.powerModifierXML = powerModifier;
   doKickAnimation();
}
function doNextLevel()
{
}
function matchOver()
{
   blnGameOn = false;
   action = "over";
   mouseTarget._x = -1000;
   mouseTarget1._x = -1000;
   mouseSpinTarget._x = -1000;
   Mouse.show();
   totalPoints += points;
   if(points <= 0)
   {
      if(totalPoints < 0)
      {
         totalPoints = 0;
      }
      msgTxt = "You lost the round!\n\nYour total was: " + totalPointsMe + "\nOpponent\'s total was: " + totalPointsYou + "\nTotal Score: " + totalPoints;
      levelMsg.gotoAndPlay(2);
      blnGameOver = true;
   }
   else if(level < numRounds)
   {
      msgTxt = "You won!\nGet ready for the next round.";
      levelMsg.gotoAndPlay(2);
      level++;
   }
   else
   {
      msgTxt = "YOU WON THE TOURNAMENT!!\nYour total was: " + totalPointsMe + "\nOpponent\'s total was: " + totalPointsYou + "\nTotal Score: " + totalPoints;
      _root.longGoalSound.start();
      levelMsg.gotoAndPlay(2);
      blnGameOver = true;
   }
}
function gameOver(flag)
{
   CLogger.trace("Soccer :: gameOver");
   _root.connectLost = flag;
   blnGameOn = false;
   var _loc3_;
   if(gameType == "single")
   {
      _loc3_ = blnPracticeSave ? casScore : henryScore;
      _parent.gameOver(_loc3_);
   }
   roundNumber = 0;
   gotoAndStop("gameOverFrame");
}
function checkSave()
{
   trace("cas is now on frame" + Cas._currentframe);
   if(Cas._currentframe >= 7 && Cas._currentframe <= 52)
   {
      _root.gameField.ball._visible = false;
   }
   if(Cas._currentframe >= 53 && Cas._currentframe <= 78)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(-10,-10);
   }
   else if(Cas._currentframe >= 19 && Cas._currentframe <= 104)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(15,0);
   }
   else if(Cas._currentframe >= 105 && Cas._currentframe <= 146)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(15,0);
   }
   else if(Cas._currentframe >= 147 && Cas._currentframe <= 182)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(5,0);
   }
   else if(Cas._currentframe >= 183 && Cas._currentframe <= 225)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(5,0);
   }
   else if(Cas._currentframe >= 226 && Cas._currentframe <= 266)
   {
      _root.blnBouncedBall = true;
      _root.gameField.ball.aX = 0;
      _root.bounceBall(15,0);
   }
   else
   {
      _root.gameField.ball._visible = false;
      gameField.ball._x = 10000;
      gameField.ball.X = 1000;
      gameField.ball.vZ = 0;
      gameField.ball.vX = 0;
      gameField.ball.aX = 0;
      gameField.ball.vY = 0;
      blnCaughtBall = true;
      Cas.gotoAndPlay("catchFrame");
   }
}
function bounceBall(xShift, yShift)
{
   hitState = "bounce";
   gameField.ball.ball.play();
   gameField.ball.VZ *= -0.08;
   gameField.ball.VX *= 0.5;
   gameField.ball.VY = -10;
}
function KCButton()
{
   clickSound.start();
   KCScreen._x = 0;
   KCScreen._y = 0;
   _root.btnActionHolder = _root.okButtonAction;
   _root.okButtonAction = _root.KCOkButton;
}
function startButton()
{
   gotoAndStop("loadingFrame");
   play();
   clickSound.start();
}
function helpMessageOk()
{
   clickSound.start();
   helpMessage._x = -500;
   helpMessage.gotoAndStop(1);
   blnGameOn = true;
   _root.okButtonAction = _root.btnActionHolder;
}
function KCOkButton()
{
   clickSound.start();
   KCScreen._y = -700;
   blnWaitForKey = false;
   _root.okButtonAction = _root.btnActionHolder;
}
function soundOff()
{
   blnSound = false;
   barSnd.setVolume(0);
   netSnd.setVolume(0);
   intro_music.setVolume(0);
   rolloverSound1.setVolume(0);
   rolloverSound2.setVolume(0);
   rolloverSound3.setVolume(0);
   clickSound1.setVolume(0);
   crowdCheer1.setVolume(0);
   crowdCheer2.setVolume(0);
   crowdCheer4.setVolume(0);
   select1Sound.setVolume(0);
   select2Sound.setVolume(0);
   crowdLoop.setVolume(0);
   kick1Sound.setVolume(0);
   kick2Sound.setVolume(0);
   kick3Sound.setVolume(0);
   jeer1Sound.setVolume(0);
   jeer2Sound.setVolume(0);
   matrixSound.setVolume(0);
   fightSong1.setVolume(0);
   fightSong1.setVolume(0);
   outroMusic.setVolume(0);
   goalSound.setVolume(0);
   whistleSound.setVolume(0);
}
function soundOn()
{
   blnSound = true;
   barSnd.setVolume(100);
   netSnd.setVolume(100);
   intro_music.setVolume(100);
   rolloverSound1.setVolume(100);
   rolloverSound2.setVolume(100);
   rolloverSound3.setVolume(100);
   clickSound1.setVolume(100);
   crowdCheer1.setVolume(100);
   crowdCheer2.setVolume(100);
   crowdCheer4.setVolume(100);
   select1Sound.setVolume(100);
   select2Sound.setVolume(100);
   crowdLoop.setVolume(100);
   kick1Sound.setVolume(100);
   kick2Sound.setVolume(100);
   kick3Sound.setVolume(100);
   jeer1Sound.setVolume(100);
   jeer2Sound.setVolume(100);
   matrixSound.setVolume(100);
   fightSong1.setVolume(100);
   fightSong1.setVolume(100);
   outroMusic.setVolume(100);
   goalSound.setVolume(100);
   whistleSound.setVolume(100);
}
function continueGame()
{
   unlock();
   _root.blnGameOn = true;
   if(kickLeft._currentframe > 1)
   {
      CLogger.trace("SOCCER :: kickLeft.henry._currentframe " + kickLeft.henry._currentframe);
      if(kickLeft.henry._currentframe < 77 && kickLeft.henry._currentframe > 2)
      {
         kickLeft.henry.radicaKicker.inKicker.play();
         kickLeft.henry.radicaKicker.play();
         kickLeft.henry.play();
      }
   }
   if(backGround._currentframe == 43)
   {
      if(backGround.weakKickGolie._currentframe < 58 && backGround.weakKickGolie._currentframe > 1)
      {
         backGround.weakKickGolie.play();
      }
   }
   if(backGround._currentframe < 42 && backGround._currentframe > 1)
   {
      backGround.play();
   }
   var _loc2_ = Cas._currentframe;
   if(_loc2_ != 1 && _loc2_ != 2 && _loc2_ != 6 && _loc2_ != 30 && _loc2_ != 52 && _loc2_ != 78 && _loc2_ != 104 && _loc2_ != 146 && _loc2_ != 182 && _loc2_ != 225 && _loc2_ != 266)
   {
      Cas.play();
   }
   if(backGround.backGround.enemyKicker_mc._currentframe == 2)
   {
      if(backGround.backGround.enemyKicker_mc.steps_mc._currentframe < 29)
      {
         backGround.backGround.enemyKicker_mc.steps_mc.play();
      }
   }
   if(backGround.backGround.enemyKicker_mc._currentframe > 2)
   {
      if(backGround.backGround.enemyKicker_mc.mcKickAnim._currentframe < 76)
      {
         backGround.backGround.enemyKicker_mc.mcKickAnim.play();
      }
   }
   if(countDown._currentframe < 90 && countDown._currentframe > 1)
   {
      countDown.play();
   }
   if(intro.intro._currentframe > 1)
   {
      intro.intro.play();
      intro.intro.goalie.play();
   }
   if(missMsg._currentframe > 1)
   {
      missMsg.play();
   }
   if(goalMsg._currentframe > 1)
   {
      goalMsg.play();
   }
   if(saveMsg._currentframe > 1)
   {
      saveMsg.play();
   }
}
function stopGame()
{
   CLogger.trace("SOCCER :: stopGame");
   lockArea();
   _root.blnGameOn = false;
   kickLeft.henry.radicaKicker.inKicker.stop();
   kickLeft.henry.radicaKicker.stop();
   kickLeft.henry.stop();
   backGround.weakKickGolie.stop();
   backGround.stop();
   intro.intro.stop();
   intro.intro.goalie.stop();
   Cas.stop();
   countDown.stop();
   if(backGround.backGround.enemyKicker_mc._currentframe > 2)
   {
      backGround.backGround.enemyKicker_mc.mcKickAnim.stop();
   }
   if(backGround.backGround.enemyKicker_mc._currentframe == 2)
   {
      backGround.backGround.enemyKicker_mc.steps_mc.stop();
   }
   if(missMsg._currentframe > 1)
   {
      missMsg.stop();
   }
   if(goalMsg._currentframe > 1)
   {
      goalMsg.stop();
   }
   if(saveMsg._currentframe > 1)
   {
      saveMsg.stop();
   }
}
function lockArea()
{
   _root.Lock_Area = true;
   _root.createEmptyMovieClip("Lock_mc",99990);
   Lock_mc.beginFill(16777215,0);
   Lock_mc.moveTo(0,0);
   Lock_mc.lineTo(640,0);
   Lock_mc.lineTo(640,400);
   Lock_mc.lineTo(0,400);
   Lock_mc.endFill();
   Lock_mc.onRollOver = function()
   {
      this.useHandCursor = false;
   };
}
function unlock()
{
   _root.Lock_Area = false;
   _root.Lock_mc.removeMovieClip();
}
function PositionsWindow(Win)
{
   Win._x = _root.g_Width / 2 - Win._width / 2;
   Win._y = (_root.g_Height - Win._height) / 2;
}
function timeoutWeakShot()
{
   CLogger.trace("TIME :: timeout ");
   TimeoutOn = false;
   clearTimeout(shotKickerInterval);
   kickLeft.henry.radicaKicker.inKicker.play();
   kickLeft.henry.radicaKicker.play();
   kickLeft.henry.gotoAndPlay(3);
   removeMovieClip(powerMover);
   action = "power";
   powerModifier = 2;
   doButtonPressed();
}
function chooseCharacter(_noOfCharacter, introClip)
{
   if(_noOfCharacter == "1")
   {
      blnPracticeSave = false;
      clearInterval(interval);
      usedLeg = "left";
      if(gameType == "single")
      {
         introClip.gotoAndPlay(71);
      }
   }
   else
   {
      blnPracticeSave = true;
      clearInterval(interval);
      if(gameType == "single")
      {
         introClip.gotoAndPlay(2);
      }
   }
   cGamePlugin.sendCharacterChosen(_noOfCharacter);
}
function endIntroAnimation()
{
   if(gameType == "multi")
   {
      cGamePlugin.sendReadyToGame();
      showWaitingMessage();
   }
   else
   {
      gotoAndStop("loadingFrame");
   }
}
function gamePause(__flag)
{
   if(!__flag)
   {
      helpRadicaIsShown = false;
      if(gameType == "single")
      {
         kickerTimeoutNo += getTimer() - helpTimerStart;
         continueGame();
      }
   }
   else
   {
      helpRadicaIsShown = true;
      if(gameType == "single")
      {
         stopGame();
         helpTimerStart = getTimer();
      }
   }
}
function showWaitingMessage()
{
   if(SysMsg != undefined)
   {
      return undefined;
   }
   attachMovie("radicaWaiting_mc","SysMsg",99999);
}
function serverParseSelected(_chosenChar)
{
   if(_chosenChar == "1")
   {
      blnPracticeSave = false;
      clearInterval(interval);
      usedLeg = "left";
      intro.intro.gotoAndPlay(71);
   }
   else
   {
      blnPracticeSave = true;
      clearInterval(interval);
      intro.intro.gotoAndPlay(2);
   }
}
function serverParseSelectedOpponent(_XMLToParse, _chosenCount)
{
   if(_XMLToParse.attributes.c == "1")
   {
      cutFunkeyName(intro.intro.playerName1,_sOpponentName);
      intro.intro.kicker_btn.enabled = false;
      if(_chosenCount == 2)
      {
         intro.intro.gotoAndPlay(2);
      }
   }
   else
   {
      cutFunkeyName(intro.intro.playerName2,_sOpponentName);
      intro.intro.keeper_btn.enabled = false;
      if(_chosenCount == 2)
      {
         intro.intro.gotoAndPlay(71);
      }
   }
}
function serverSaidChangeScore(_my, _opp)
{
   if(blnPracticeSave)
   {
      if(_my != null)
      {
         userScoreShow = _my;
         userScore = _my;
      }
      if(_opp != null)
      {
         opponentScoreShow = _opp;
         opponentScore = _opp;
      }
   }
   else
   {
      if(_my != null)
      {
         userScore = _my;
      }
      if(_opp != null)
      {
         opponentScore = _opp;
      }
   }
}
function serverPlayAgain()
{
   userScore = 0;
   opponentScore = 0;
   userScoreShow = 0;
   opponentScoreShow = 0;
   _global.setTimeout(this,"gotoAndPlay",1000,"introFrame");
   radicaGameStarted = false;
   cGamePlugin._gameStarted = false;
   if(SysMsg != undefined)
   {
      SysMsg.removeMovieClip();
   }
}
function clickOnPlayAgain()
{
   showWaitingMessage();
   playAgainPressed = true;
}
function cutFunkeyName(_textField, _funkeyName)
{
   _textField.text = _funkeyName;
   var _loc4_;
   var _loc3_;
   var _loc2_;
   if(_textField.textWidth > _textField._width - 10)
   {
      _textField.text += "...";
      _loc4_ = _textField.textWidth;
      _loc3_ = _textField._width - 10;
      _loc2_ = _loc4_;
      while(_loc2_ >= _loc3_)
      {
         if(_textField.textWidth <= _textField._width - 10)
         {
            break;
         }
         _textField.text = _textField.text.substring(_textField.text.length - 4,0) + "...";
         _loc2_ = _loc2_ - 1;
      }
   }
}
function serverMoving(xmlChild)
{
   if(!blnPracticeSave)
   {
      backGround.backGround.cas.moveDirection = xmlChild.attributes.d;
      if(xmlChild.attributes.d == "0")
      {
         backGround.backGround.cas._x = 720 - Number(xmlChild.attributes.x);
      }
   }
   else
   {
      backGround.backGround.enemyKicker_mc.moveDirection = xmlChild.attributes.d;
      if(xmlChild.attributes.d == "0")
      {
         backGround.backGround.enemyKicker_mc._x = 650 - Number(xmlChild.attributes.x);
      }
   }
}
var renderHorCenter = 400;
var renderVertCenter = 280;
var viewDist = 750;
var farZ = null;
var centerZ = null;
var scaleCorrection = 0.9;
var startWidth = 180;
var centerWidth = 40;
var floorY = null;
var zAccel = 1.5;
var blnCheckGoal = false;
var hitState = "fly";
var jumpDirectionTemp;
var moveInterval;
_root.onEnterFrame = function()
{
   if(cGamePlugin._bGameOverFlag)
   {
      if(Number(cGamePlugin._nGameOverReason) > 2)
      {
         gameOver(false);
         cGamePlugin._bGameOverFlag = false;
         _parent.gameOver(userScore,opponentScore,cGamePlugin._nGameOverReason);
         return undefined;
      }
   }
   var _loc12_;
   if(gameType == "single" && !helpRadicaIsShown && TimeoutOn)
   {
      _loc12_ = getTimer() - kickerTimeoutNo;
      if(_loc12_ >= 15000)
      {
         timeoutWeakShot();
      }
   }
   if(gameType == "multi" && TimeoutOn)
   {
      _loc12_ = getTimer() - kickerTimeoutNo;
      if(_loc12_ >= 15000)
      {
         timeoutWeakShot();
      }
   }
   var _loc5_;
   if(_root.timer >= 0)
   {
      _root.timer = 1000;
      _root.clock.text = Math.floor(_root.timer / 60);
      _root.clock.text += ":";
      _loc5_ = String(Math.floor(_root.timer % 60));
      if(_loc5_.length == 1)
      {
         _loc5_ = "0" + _loc5_;
      }
      _root.clock.text += _loc5_;
   }
   else if(_root.blnGameOn)
   {
      gameOver();
   }
   var _loc7_;
   var _loc4_;
   var _loc10_;
   var _loc6_;
   var _loc13_;
   var _loc8_;
   var _loc9_;
   var _loc11_;
   if(_root.blnGameOn)
   {
      _root.timer -= 1 / _root.frameRate;
      if(action == "angle")
      {
         mouseTarget.gotoAndStop(1);
         vXHolder = (- (1 - _xmouse / ballStartX)) * maxPowerX;
         vYHolder = (- (1 - _ymouse / ballStartY)) * maxPowerY;
         mouseTarget._x = _xmouse;
         mouseTarget._y = _ymouse;
      }
      else if(action == "spin")
      {
         if(_xmouse > ballStartX - boxWidth / 2 && _xmouse < ballStartX + boxWidth / 2 && _ymouse < ballStartY && _ymouse > ballStartY - boxHeight)
         {
            aXHolder = (1 - _xmouse / ballStartX) * maxSpinX;
            aYHolder = (1 - _ymouse / (ballStartY - boxHeight / 2)) * maxSpinY;
            mouseTarget.gotoAndStop(25 + Math.floor(20 * ((_xmouse - ballStartX) / (boxScale / 2))));
         }
      }
      else if(action == "posKicker")
      {
         if(canMove)
         {
            mouseTarget._y = 200;
            if(_root._xmouse > _root.kicker._x + 110 && _root.kickLeft._x + 110 < rightBoard - 10)
            {
               moveDirection = 1;
               frameDirection = 1;
               if(_root.kicker == kickLeft)
               {
                  frameDirection = -1;
               }
               _root.kicker._x += moveDirection * _root.yourMoveSpeed;
               if(_root.kicker.moveDirection == undefined || _root.kicker.moveDirection == 0 || _root.kicker.moveDirection == 1)
               {
                  _root.kicker.moveDirection = 2;
                  cGamePlugin.sendMoving(kicker.moveDirection,0);
               }
            }
            else if(_xmouse < _root.kicker._x - 80 && _root.kickLeft._x - 80 > leftBoard + 10)
            {
               _root.moveDirection = -1;
               frameDirection = -1;
               if(_root.kicker == kickLeft)
               {
                  frameDirection = 1;
               }
               _root.kicker._x += moveDirection * _root.yourMoveSpeed;
               if(_root.kicker.moveDirection == undefined || _root.kicker.moveDirection == 0 || _root.kicker.moveDirection == 2)
               {
                  _root.kicker.moveDirection = 1;
                  cGamePlugin.sendMoving(kicker.moveDirection,0);
               }
            }
            else if(_root.kicker.moveDirection == undefined || _root.kicker.moveDirection == 2 || _root.kicker.moveDirection == 1)
            {
               _root.kicker.moveDirection = 0;
               _loc7_ = (kicker._x - 185) / 3.9;
               cGamePlugin.sendMoving(kicker.moveDirection,_loc7_);
            }
         }
         else if(_root.kicker.moveDirection == undefined || _root.kicker.moveDirection == 2 || _root.kicker.moveDirection == 1)
         {
            _root.kicker.moveDirection = 0;
            _loc7_ = (kicker._x - 185) / 3.9;
            cGamePlugin.sendMoving(kicker.moveDirection,_loc7_);
         }
         _loc4_ = _root._xmouse;
         if(_loc4_ < 210)
         {
            _loc4_ = 210;
         }
         else if(_loc4_ > 690)
         {
            _loc4_ = 690;
         }
         _loc10_ = _loc4_ - ballStartX;
         _loc6_ = _loc10_ * 100 / ballStartX;
         _loc13_ = boxScale / 2 * _loc6_ / 100;
         _loc8_ = 94 * _loc6_ / 100;
         mouseSpinTargetXOld = ballStartX + _loc13_;
         mouseTarget._x = ballStartX - _loc8_;
         mouseTarget1.gotoAndStop(25 - Math.floor(20 * ((mouseSpinTargetXOld - ballStartX) / (boxScale / 2))));
         vXHolder = (- (1 - mouseTarget._x / ballStartX)) * maxPowerX;
         vYHolder = (- (1 - mouseTarget._y / ballStartY)) * maxPowerY;
         aXHolder = (1 - mouseSpinTargetXOld / ballStartX) * maxSpinX;
         aYHolder = (1 - mouseSpinTarget._y / (ballStartY - boxHeight / 2)) * maxSpinY;
         canMove = true;
         if(_xmouse < leftBoard && _root.kickLeft._x - 80 < leftBoard)
         {
            canMove = false;
            _root.kickLeft._x = leftBoard + 81;
         }
         else if(_xmouse > rightBoard && _root.kickLeft._x + 110 > rightBoard)
         {
            canMove = false;
            _root.kickLeft._x = rightBoard - 111;
         }
         if(_root.kickLeft._visible)
         {
            if(_xmouse + 50 < leftBoard && _root.kickLeft._x - 80 == leftBoard || _xmouse + 50 > rightBoard && _root.kickLeft._x + 110 == rightBoard)
            {
               canMove = false;
            }
            else if(_xmouse + 50 > leftBoard && _root.kickLeft._x - 80 == leftBoard || _xmouse + 50 < rightBoard && _root.kickLeft._x + 110 == rightBoard)
            {
               canMove = true;
            }
         }
      }
      else if(action != "power")
      {
         if(action == "kick")
         {
            if(!blnShooting)
            {
               gameField.ball.VY += zAccel;
               gameField.ball.x += gameField.ball.VX;
               gameField.ball.y += gameField.ball.VY;
               gameField.ball.z += gameField.ball.VZ;
               if(gameField.ball.y > floorY)
               {
                  gameField.ball.y = floorY;
                  gameField.ball.VY *= -0.3;
               }
               render(gameField.ball);
               if(gameField.ball.z < 200 && !blnCheckGoal)
               {
                  blnCheckGoal = true;
                  if(gameField.ball.VZ < 0)
                  {
                     gameField.ball.ball.gotoAndStop(1);
                  }
                  checkGoal();
                  doResolve();
                  action = "resolve";
               }
               if(gameField.ball.z < 100)
               {
                  gameField.ball.VZ = 0;
               }
               if(_root.casMustSaveLowBall)
               {
               }
            }
            else
            {
               if(!matrixPause)
               {
                  gameField.iBall.vX += gameField.iBall.aX;
                  gameField.iBall.vY += gameField.iBall.aY;
                  gameField.iBall.vZ += gameField.iBall.aZ;
                  gameField.iBall.X += gameField.iBall.vX;
                  gameField.iBall.Y += gameField.iBall.vY;
                  gameField.iBall.Z += gameField.iBall.vZ;
                  gameField.iBall._x = gameField.iBall.X;
                  if(gameField.iBall.Y > boundY - horizonY * (gameField.iBall.Z / horizonZ))
                  {
                     gameField.iBall.vY *= -1;
                     gameField.iBall.vZ += frictionZ;
                     gameField.iBall._y = boundY - horizonY * (gameField.iBall.Z / horizonZ);
                     gameField.iBall.vY += extraBounceY;
                  }
                  else
                  {
                     gameField.iBall._y = gameField.iBall.Y;
                  }
                  if(!blnPassedBlockers && gameField.iBall.Z > blockerDist)
                  {
                     blnPassedBlockers = true;
                  }
                  if(!(gameField.iBall.Z >= horizonZ || gameField.iBall.Z < 0 || gameField.iBall.vZ < 0))
                  {
                     gameField.iBall.realZ = gameField.iBall.Z;
                     gameField.iBall._width = gameField.iBall._height = farHorizonScale + (boxScale - farHorizonScale) * ((farHorizonZ - gameField.iBall.Z) * (farHorizonZ - gameField.iBall.Z) / (farHorizonZ * farHorizonZ));
                  }
                  gameField.iBall.X = gameField.iBall._x;
                  gameField.iBall.Y = gameField.iBall._y;
                  gameField.iBall.Z = gameField.iBall.realZ;
               }
               if(!_root.matrixPause)
               {
                  gameField.ball.vXInitial += gameField.ball.aXInitial;
                  gameField.ball.vYInitial += gameField.ball.aYInitial;
                  gameField.ball.XInitial += gameField.ball.vXInitial;
                  gameField.ball.YInitial += gameField.ball.vYInitial;
                  gameField.ball.ZInitial += gameField.ball.vZInitial;
                  gameField.ball._y -= 20;
                  if(!blnPassedBlockers && gameField.ball.ZInitial > blockerDist)
                  {
                     blnPassedBlockers = true;
                  }
                  if(!(gameField.ball.ZInitial >= horizonZ || gameField.ball.ZInitial < 0 || gameField.ball.vZInitial < 0))
                  {
                     gameField.ball.realZ = gameField.ball.ZInitial;
                     gameField.ball._width = gameField.ball._height = farHorizonScale + (boxScale - farHorizonScale) * ((farHorizonZ - gameField.ball.ZInitial) * (farHorizonZ - gameField.ball.ZInitial) / (farHorizonZ * farHorizonZ));
                     _loc9_ = 17 * scaleIndex;
                     if(gameField.ball._width < _loc9_ && !matrixListener)
                     {
                        _root.matrixListener = true;
                        _root.matrixPause = true;
                        backGround.ball._width = backGround.ball._height = gameField.ball._width;
                        backGround.ball._x = gameField.ball._x;
                        backGround.ball._y = gameField.ball._y;
                        backGround.ball.rasX = 400 - backGround.ball._x;
                        backGround.ball.rasY = 280 - backGround.ball._y;
                        CLogger.trace("backGround.ball._y " + backGround.ball._y);
                        backGround.ball.stepX = backGround.ball.rasX / 20;
                        backGround.ball.stepY = backGround.ball.rasY / 20;
                        gameField.ball._visible = false;
                        backGround.ball._visible = true;
                        backGround.play();
                        gameField.ball.vX = - gameField.ball.vX;
                        gameField.ball.aX = - gameField.ball.aX;
                        gameField.ball.tZ = gameField.ball.Z;
                        gameField.ball.tZ1 = 0;
                        gameField.ball.tZ2 = 0;
                        return undefined;
                     }
                  }
                  gameField.ball.XInitial = gameField.ball._x;
                  gameField.ball.YInitial = gameField.ball._y;
                  gameField.ball.ZInitial = gameField.ball.realZ;
               }
               if(_root.matrixPause1)
               {
                  gameField.ball.VY += zAccel;
                  gameField.ball.x += gameField.ball.VX;
                  gameField.ball.y += gameField.ball.VY;
                  gameField.ball.z += gameField.ball.VZ;
                  if(gameField.ball.y > floorY)
                  {
                     gameField.ball.VY *= -0.3;
                  }
                  render(gameField.ball);
                  if(gameField.ball.z < 200 && !blnCheckGoal)
                  {
                     blnCheckGoal = true;
                     if(gameField.ball.VZ < 0)
                     {
                        gameField.ball.ball.gotoAndStop(1);
                     }
                     trace("bBsReseived = " + bBsReseived);
                     checkGoal();
                     doResolve();
                     action = "resolve";
                  }
                  if(gameField.ball.z < 100)
                  {
                     gameField.ball.VZ = 0;
                  }
                  gameField.ball.X = gameField.ball._x;
                  gameField.ball.Y = gameField.ball._y;
                  gameField.ball.Z = gameField.ball.realZ;
                  if(blnShooting)
                  {
                     if(gameType == "multi")
                     {
                        if(Cas._x > Cas.nXPos && Cas._currentframe <= 2 && Math.abs(Cas._x - Cas.nXPos) > 10)
                        {
                           Cas._x -= goalieMoveSpeed + level;
                           newFrame = Cas.readyMan._currentframe - 1;
                           if(newFrame < 1)
                           {
                              newFrame = 22;
                           }
                           Cas.readyMan.gotoAndStop(newFrame);
                        }
                        if(Cas._x < Cas.nXPos && Cas._currentframe <= 2 && Math.abs(Cas._x - Cas.nXPos) > 10)
                        {
                           Cas._x += goalieMoveSpeed + level;
                           newFrame = Cas.readyMan._currentframe + 1;
                           if(newFrame > 22)
                           {
                              newFrame = 1;
                           }
                           if(Cas.readyMan._currentframe != 23)
                           {
                              Cas.readyMan.gotoAndStop(newFrame);
                           }
                        }
                        if(Math.abs(Cas._x - Cas.nXPos) < 10)
                        {
                           if(!Cas.jumped)
                           {
                              Cas.jumped = true;
                              _global.setTimeout(casJumping,600);
                           }
                        }
                     }
                     else
                     {
                        trace("zForAIJumping " + zForAIJumping);
                        if(gameField.ball.x > Cas._x - 460 && Cas._currentframe <= 2)
                        {
                           if(gameField.ball.x > Cas._x - 460 + 50 && gameField.ball.z < zForAIJumping)
                           {
                              if(!Cas.jumped)
                              {
                                 Cas.jumped = true;
                                 if(gameField.ball._y < 260)
                                 {
                                    jumpDirectionTemp = "jumpRightFrame";
                                    Cas.gotoAndPlay("jumpRight9_mc");
                                 }
                                 else
                                 {
                                    Cas.gotoAndPlay("jumpRightFrame");
                                 }
                              }
                           }
                           else if(gameField.ball.x <= Cas._x - 460 + 50 && gameField.ball.z < zForAIJumping && gameField.ball._y < 260)
                           {
                              if(!Cas.jumped)
                              {
                                 Cas.jumped = true;
                                 jumpDirectionTemp = "jumpRightFrame";
                                 Cas.gotoAndPlay("upHandsFrame");
                              }
                           }
                           else
                           {
                              Cas._x += goalieMoveSpeed + level;
                              newFrame = Cas.readyMan._currentframe + 1;
                              if(newFrame > 29)
                              {
                                 newFrame = 1;
                              }
                              Cas.readyMan.gotoAndStop(newFrame);
                           }
                        }
                        if(gameField.ball.x < Cas._x - 460 && Cas._currentframe <= 2)
                        {
                           if(gameField.ball.x < Cas._x - 460 - 50 && gameField.ball.z < zForAIJumping)
                           {
                              if(!Cas.jumped)
                              {
                                 Cas.jumped = true;
                                 if(gameField.ball._y < 260)
                                 {
                                    jumpDirectionTemp = "jumpLeftFrame";
                                    Cas.gotoAndPlay("jumpLeft9_mc");
                                 }
                                 else
                                 {
                                    Cas.gotoAndPlay("jumpLeftFrame");
                                 }
                              }
                           }
                           else if(gameField.ball.x >= Cas._x - 460 - 50 && gameField.ball.z < zForAIJumping && gameField.ball._y < 260)
                           {
                              if(!Cas.jumped)
                              {
                                 Cas.jumped = true;
                                 jumpDirectionTemp = "jumpLeftFrame";
                                 Cas.gotoAndPlay("upHandsFrame");
                              }
                           }
                           else
                           {
                              Cas._x -= goalieMoveSpeed + level;
                              newFrame = Cas.readyMan._currentframe - 1;
                              if(newFrame < 1)
                              {
                                 newFrame = 29;
                              }
                              Cas.readyMan.gotoAndStop(newFrame);
                           }
                        }
                     }
                  }
                  else if(_xmouse > Cas._x + Cas._width / 2)
                  {
                     if(Cas._currentframe <= 2 && !blnShooting && !blnCaughtBall && !casMustSaveLowBall)
                     {
                        moveDirection = 1;
                        Cas._x += moveDirection * yourMoveSpeed;
                        newFrame = Cas.readyMan._currentframe + moveDirection;
                        if(newFrame > 22)
                        {
                           newFrame = 1;
                        }
                        Cas.readyMan.gotoAndStop(newFrame);
                     }
                  }
                  else if(_xmouse < Cas._x - Cas._width / 2)
                  {
                     if(Cas._currentframe <= 2 && !blnShooting && !blnCaughtBall && !casMustSaveLowBall)
                     {
                        moveDirection = -1;
                        Cas._x += moveDirection * (yourMoveSpeed + bonusGoalie);
                        newFrame = Cas.readyMan._currentframe + moveDirection;
                        if(newFrame < 1)
                        {
                           newFrame = 22;
                        }
                        Cas.readyMan.gotoAndStop(newFrame);
                     }
                  }
                  else if(_ymouse < 175)
                  {
                     if(Cas._currentframe <= 2 && !blnShooting && !blnCaughtBall && !casMustSaveLowBall)
                     {
                        Cas.readyMan.gotoAndStop("upHandsFrame");
                     }
                  }
                  else if(Cas._currentframe <= 2 && !blnShooting && !blnCaughtBall && !casMustSaveLowBall)
                  {
                     Cas.readyMan.gotoAndStop(1);
                  }
               }
            }
         }
         else if(action == "resolve")
         {
            if(hitState == "bounce")
            {
               gameField.ball.VY += zAccel;
               gameField.ball.x += gameField.ball.VX;
               gameField.ball.y += gameField.ball.VY;
               gameField.ball.z += gameField.ball.VZ;
               if(gameField.ball.y > floorY)
               {
                  gameField.ball.y = floorY;
                  gameField.ball.VY *= -0.8;
                  gameField.ball.VZ *= 0.8;
               }
               render(gameField.ball);
            }
            else if(hitState == "save" || hitState == "goal")
            {
               gameField.ball.VY += zAccel;
               gameField.ball.x += gameField.ball.VX;
               gameField.ball.y += gameField.ball.VY;
               gameField.ball.z += gameField.ball.VZ;
               if(gameField.ball.y > floorY)
               {
                  gameField.ball.VY *= -0.3;
               }
               render(gameField.ball);
               if(gameField.ball.z < 100 || hitState == "goal")
               {
                  gameField.ball.VZ = 0;
               }
            }
            if(hitState == "outOfGoal" || hitState == "miss")
            {
               gameField.ball.VY += zAccel;
               gameField.ball.x += gameField.ball.VX;
               gameField.ball.y += gameField.ball.VY;
               gameField.ball.z += gameField.ball.VZ;
               if(gameField.ball.y > floorY)
               {
                  gameField.ball.VY *= -0.3;
               }
               render(gameField.ball);
               if(gameField.ball._x > 800 || gameField.ball._y > 600 || gameField.ball._x < 0 || gameField.ball._y < 0)
               {
                  gameField.ball.removeMovieClip();
               }
            }
            resolveTime--;
            if(resolveTime < 0)
            {
               if(blnPracticeSave)
               {
                  blnShooting = false;
               }
               else if(blnPracticeKick)
               {
                  blnShooting = true;
               }
               else if(blnShooting)
               {
                  blnShooting = false;
               }
               else
               {
                  blnShooting = true;
               }
               GoalkeeperAIDone = false;
               CLogger.trace("BEGIN START NEW ROUND ");
               if(cGamePlugin._bGameOverFlag)
               {
                  gameOver(false);
                  cGamePlugin._bGameOverFlag = false;
                  if(blnPracticeSave)
                  {
                     userScore = userScoreShow;
                     opponentScore = opponentScoreShow;
                  }
                  _parent.gameOver(userScore,opponentScore,cGamePlugin._nGameOverReason);
                  return undefined;
               }
               if(gameType == "multi")
               {
                  if(!playAgainPressed)
                  {
                     mouseTarget._x = 1200;
                     mouseTarget1._x = 1200;
                     CLogger.trace("SOCCER :: lastPlayedCharacter " + lastPlayedCharacter + "   " + cGamePlugin._iShooseCharacter);
                     if(lastPlayedCharacter == cGamePlugin._iShooseCharacter)
                     {
                        cGamePlugin.sendReadyToGame();
                     }
                     else
                     {
                        scoreMyToSet = userScoreShow;
                        scoreOppToSet = opponentScoreShow;
                        cGamePlugin._gameStarted = false;
                        removeMovieClip(mouseTarget);
                        removeMovieClip(mouseTarget1);
                        removeMovieClip(frameMc);
                        gotoAndStop("introFrame");
                     }
                  }
                  else
                  {
                     playAgainPressed = false;
                  }
               }
               else if(roundNumber == roundsToChangeCharacter)
               {
                  scoreMyToSet = userScoreShow;
                  scoreOppToSet = opponentScoreShow;
                  removeMovieClip(mouseTarget);
                  removeMovieClip(mouseTarget1);
                  removeMovieClip(frameMc);
                  gotoAndStop("introFrame");
               }
               else
               {
                  countDown._visible = true;
                  countDown.gotoAndPlay(2);
                  _loc11_ = random(10);
                  zForAIJumping = _loc11_ >= chanceToSave ? 200 : 900;
                  trace("chanceToSave " + chanceToSave);
               }
               _root.action = "waitingForCountdown";
               gameField.ball.vZ = 0;
               gameField.ball.vX = 0;
               gameField.ball.aX = 0;
               gameField.ball.vY = 0;
               gameField.ball.ball.gotoAndStop(1);
            }
            gameField.ball.vX += gameField.ball.aX;
            gameField.ball.vY += gameField.ball.aY;
            gameField.ball.X += gameField.ball.vX;
            gameField.ball.Y += gameField.ball.vY;
            gameField.ball.Z += gameField.ball.vZ;
            gameField.ball.tZ -= gameField.ball.vZ;
            gameField.ball.tZ1 + gameField.ball.vZ;
            if(gameField.ball.tZ < 0)
            {
            }
         }
      }
      if(action == "shotOn")
      {
         resolveTime--;
         if(resolveTime == 0)
         {
         }
         if(gameType == "single")
         {
            doEnemyShot();
         }
         if(!_root.CasStop && !casMustSaveLowBall)
         {
            trace("Cas._currentframe " + Cas._currentframe);
            trace("blnCaughtBall " + blnCaughtBall);
            if(_xmouse > Cas._x + 30 && Cas._x < 700)
            {
               if(Cas._currentframe <= 2 && !blnCaughtBall)
               {
                  moveDirection = 1;
                  Cas._x += moveDirection * yourMoveSpeed;
                  if(Cas._x >= 700)
                  {
                     Cas._x = 700;
                  }
                  newFrame = Cas.readyMan._currentframe + moveDirection;
                  if(newFrame > 22)
                  {
                     newFrame = 1;
                  }
                  Cas.readyMan.gotoAndStop(newFrame);
                  if(Cas.moveDirection == undefined || Cas.moveDirection == 0 || Cas.moveDirection == 1)
                  {
                     Cas.moveDirection = 2;
                     cGamePlugin.sendMoving(Cas.moveDirection,0);
                  }
               }
            }
            else if(_xmouse < Cas._x - 130 && Cas._x > 185)
            {
               if(Cas._currentframe <= 2 && !blnCaughtBall)
               {
                  moveDirection = -1;
                  Cas._x += moveDirection * (yourMoveSpeed + bonusGoalie);
                  if(Cas._x <= 185)
                  {
                     Cas._x = 185;
                  }
                  newFrame = Cas.readyMan._currentframe + moveDirection;
                  if(newFrame < 1)
                  {
                     newFrame = 22;
                  }
                  Cas.readyMan.gotoAndStop(newFrame);
                  if(Cas.moveDirection == undefined || Cas.moveDirection == 2 || Cas.moveDirection == 0)
                  {
                     Cas.moveDirection = 1;
                     cGamePlugin.sendMoving(Cas.moveDirection,0);
                  }
               }
            }
            else
            {
               if(Cas.moveDirection == undefined || Cas.moveDirection == 2 || Cas.moveDirection == 1)
               {
                  Cas.moveDirection = 0;
                  _loc7_ = (Cas._x - 185) / 2.11;
                  CLogger.trace("WW :: coordX " + _loc7_);
                  cGamePlugin.sendMoving(Cas.moveDirection,_loc7_);
               }
               if(Cas._currentframe <= 2 && !blnShooting && !blnCaughtBall)
               {
                  Cas.readyMan.gotoAndStop(1);
               }
            }
         }
         else
         {
            _loc7_ = (Cas._x - 185) / 2.11;
            CLogger.trace("WW :: coordX " + _loc7_);
            cGamePlugin.sendMoving("0",_loc7_);
         }
      }
      if(blnPracticeKick)
      {
         goal.golie._x = 10000;
      }
   }
};
_root.onMouseDown = function()
{
   if(_root._ymouse < 0)
   {
      trace("1");
      return undefined;
   }
   if(_root.frameMc.mc_sound.hitTest(_root._xmouse,_root._ymouse,true))
   {
      trace("2");
      return undefined;
   }
   if(_root.frameMc.btn_help.hitTest(_root._xmouse,_root._ymouse,true))
   {
      CLogger.trace("3");
      return undefined;
   }
   if(_xmouse > 195 && _xmouse < 255 && _ymouse > 12 && _ymouse < 72)
   {
      return undefined;
   }
   if(_xmouse > 719 && _ymouse < 94)
   {
      return undefined;
   }
   if(helpRadicaIsShown)
   {
      return undefined;
   }
   if(action != "power" && blnGameOn)
   {
      _root.doButtonPressed();
   }
};
