function initNudgeClips()
{
   arrNudgeClips = new Array(mcBackground,mcHighest,txtScore,mcScoreCover,mcBallsHolder,switchBonusLight,mulLight2X,mulLight3X,mulLight4X,mulLight5X,borderLights,plunger1.mcSpring,assemblingCar,carPartSign,speedLight,leftLongStrip,rightLongStrip,leftStrip,rightStrip,centerStrip,btnHelp,mcTachometer,multiballLight);
   var i = 2;
   while(i <= 4)
   {
      arrNudgeClips.push(eval("leftFlipper" + i + ".mcFlipperAnimation"));
      arrNudgeClips.push(eval("rightFlipper" + i + ".mcFlipperAnimation"));
      i++;
   }
   var i = 1;
   while(i <= 8)
   {
      arrNudgeClips.push(eval("greenBumper" + i + ".mcHitAnimation"));
      arrNudgeClips.push(eval("yellowBumper" + i + ".mcHitAnimation"));
      i++;
   }
   arrNudgeClips.push(mcLeftRamp,mcRightRamp,mcMRamp,mcCenterRamp,mcLeftBLoopRamp,mcLeftTLoopRamp,mcRightBLoopRamp,mcRightTLoopRamp,leftFlipper.mcFlipperAnimation,rightFlipper.mcFlipperAnimation,leftBumper.mcHitAnimation,rightBumper.mcHitAnimation);
}
function nudge()
{
   if(blnNudge || blnTilt)
   {
      return undefined;
   }
   blnNudge = true;
   arrNudgeTime.push(getTimer());
   if(arrNudgeTime.length > 4)
   {
      arrNudgeTime.shift();
   }
   var _loc2_;
   if(arrNudgeTime[3] - arrNudgeTime[0] < 10000)
   {
      blnTilt = true;
      mcScoreCover.gotoAndPlay(1);
      txtScore.text = "TILT";
      _loc2_ = 0;
      while(_loc2_ < arrFlippers.length)
      {
         if(arrFlippers[_loc2_].blnFlipped == true)
         {
            arrFlippers[_loc2_].release();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   var _loc4_ = arrNudgeClips.length;
   var _loc3_ = 0;
   while(_loc3_ < _loc4_)
   {
      arrNudgeClips[_loc3_]._y -= 10;
      _loc3_ = _loc3_ + 1;
   }
   setTimeout(unnudge,100);
   setTimeout(resetNudge,500);
   var _loc1_ = 0;
   while(_loc1_ < arrBalls.length)
   {
      if(arrBalls[_loc1_].blnLockMovement)
      {
         arrBalls[_loc1_].y -= 10;
         arrBalls[_loc1_]._y -= 10;
      }
      else
      {
         arrBalls[_loc1_].vY -= 4;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function unnudge()
{
   var _loc3_ = arrNudgeClips.length;
   var _loc2_ = 0;
   while(_loc2_ < _loc3_)
   {
      arrNudgeClips[_loc2_]._y += 10;
      _loc2_ = _loc2_ + 1;
   }
   var _loc1_ = 0;
   while(_loc1_ < arrBalls.length)
   {
      if(arrBalls[_loc1_].blnLockMovement)
      {
         arrBalls[_loc1_].y += 10;
         arrBalls[_loc1_]._y += 10;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function resetNudge()
{
   blnNudge = false;
}
function soundsInit()
{
   leftBumper.sound = sndBumper1;
   rightBumper.sound = sndBumper1;
   yellowBumper1.sound = sndBumper2;
   yellowBumper2.sound = sndBumper2;
   yellowBumper3.sound = sndBumper2;
   yellowBumper4.sound = sndBumper2;
   yellowBumper5.sound = sndBumper2;
   yellowBumper6.sound = sndBumper2;
   yellowBumper7.sound = sndBumper2;
   yellowBumper8.sound = sndBumper2;
   greenBumper1.sound = sndBumper2;
   greenBumper2.sound = sndBumper2;
   greenBumper3.sound = sndBumper2;
   greenBumper4.sound = sndBumper2;
   greenBumper5.sound = sndBumper2;
   greenBumper6.sound = sndBumper2;
   greenBumper7.sound = sndBumper2;
   greenBumper8.sound = sndBumper2;
   yellowBumper1.constantSound = true;
   yellowBumper2.constantSound = true;
   yellowBumper3.constantSound = true;
   yellowBumper4.constantSound = true;
   yellowBumper5.constantSound = true;
   yellowBumper6.constantSound = true;
   yellowBumper7.constantSound = true;
   yellowBumper8.constantSound = true;
   greenBumper1.constantSound = true;
   greenBumper2.constantSound = true;
   greenBumper3.constantSound = true;
   greenBumper4.constantSound = true;
   greenBumper5.constantSound = true;
   greenBumper6.constantSound = true;
   greenBumper7.constantSound = true;
   greenBumper8.constantSound = true;
   leftBumper.constantSound = true;
   rightBumper.constantSound = true;
}
function pushBall()
{
   trace(ballsLeft);
   sndRev.start();
   mcBallsHolder.mcPusher.play();
   mcBallsHolder["mcBall" + (ballNumber + 1 - ballsLeft)].play();
   playSound(sndLoad,0,1,100);
   trace(" \tPUSH BALL");
   ballsLeft--;
   mcBallsHolder.nextBall = ballNumber + 1 - ballsLeft;
   mcBallsHolder.onEnterFrame = function()
   {
      var _loc2_ = this._parent.ballNumber;
      while(_loc2_ >= this.nextBall)
      {
         this["mcBall" + _loc2_]._y += 1;
         if(_loc2_ == this.nextBall && this["mcBall" + _loc2_]._y >= this._parent.lastBallY)
         {
            trace(" \tBALL ARRIVE");
            delete this.onEnterFrame;
         }
         _loc2_ = _loc2_ - 1;
      }
   };
}
function ballInPlace()
{
   ballEmitter1.curBall._visible = true;
   var _loc1_ = mcBallsHolder["mcBall" + (ballNumber - ballsLeft)];
   _loc1_.swapDepths(mcBallsHolder.getNextHighestDepth());
   _loc1_.removeMovieClip();
}
function addBall()
{
   ballNumber++;
   mcBallsHolder.attachMovie("mcPhantomBall","mcBall" + ballNumber,ballNumber,{_x:6,_y:-24});
   var obj = mcBallsHolder["mcBall" + ballNumber];
   mcBallsHolder.attachMovie("mcHolderMask","mcHolderMask" + ballNumber,1000 + ballNumber);
   obj.setMask(eval("mcBallsHolder.mcHolderMask" + ballNumber));
   obj.maskMC = eval("mcBallsHolder.mcHolderMask" + ballNumber);
   obj.maxY = lastBallY - ballInterval * ballsLeft - 3;
   ballsLeft++;
   obj.onEnterFrame = function()
   {
      this._y += 3;
      if(this._y > this.maxY)
      {
         this.maskMC.removeMovieClip();
         this.setMask(null);
         delete this.onEnterFrame;
      }
   };
}
function startFranticLights()
{
   blnFranticLights = true;
   posInt = setInterval(this,"switchFranticLetter",360);
   leftLongStrip.gotoAndPlay(1);
   leftStrip.gotoAndPlay(1);
   rightLongStrip.gotoAndPlay(1);
   rightStrip.gotoAndPlay(1);
   mulLight2X.gotoAndPlay("ON");
   mulLight3X.gotoAndPlay("ON");
   mulLight4X.gotoAndPlay("ON");
   mulLight5X.gotoAndPlay("ON");
   speedLight.gotoAndPlay("ON");
   borderLights.gotoAndPlay(1);
}
function stopFranticLights()
{
   if(blnPause)
   {
      return undefined;
   }
   blnFranticLights = false;
   clearInterval(posInt);
   eval("mulLight" + scoreMultiplier + "X").gotoAndStop("ON");
   if(score != 0)
   {
      _parent.setScore(score);
      _parent.gameOver();
      trace("_parent.gameOver()  called");
   }
   clearStripLights();
   borderLights.gotoAndStop(1);
   leftLongStrip.gotoAndStop(1);
   leftStrip.gotoAndStop(1);
   rightLongStrip.gotoAndStop(1);
   rightStrip.gotoAndStop(1);
   mulLight2X.gotoAndStop("OFF");
   mulLight3X.gotoAndStop("OFF");
   mulLight4X.gotoAndStop("OFF");
   mulLight5X.gotoAndStop("OFF");
   speedLight.gotoAndStop("OFF");
}
function clearStripLights()
{
   leftLongStrip.gotoAndStop(1);
   leftStrip.gotoAndStop(1);
   rightLongStrip.gotoAndStop(1);
   rightStrip.gotoAndStop(1);
}
function switchFranticLetter()
{
}
function scenarioInit()
{
   ballsLeft = 4;
   ballNumber = 4;
   scoreMultiplier = 1;
   arrMultiballConditions = new Array(0,0,0,0);
   speedBonusState = 0;
   blnSpeedBonus = false;
   initNudgeClips();
   curCarPart = 0;
   assemblingCar._visible = false;
   var _loc2_ = arrComponents.length;
   var _loc1_;
   _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      if(arrComponents[_loc1_]._name == "enterBRamp" || arrComponents[_loc1_]._name == "leaveBRamp" || arrComponents[_loc1_]._name == "enterTRamp" || arrComponents[_loc1_]._name == "leaveTRamp")
      {
      }
      _loc1_ = _loc1_ + 1;
   }
}
function clearLights()
{
   eval("mulLight" + scoreMultiplier + "X").gotoAndStop("OFF");
   scoreMultiplier = 1;
   arrMultiballConditions = new Array(0,0,0,0);
   clearStripLights();
   speedBonusState = 0;
   blnSpeedBonus = false;
   speedLight.gotoAndStop("OFF");
   speedLight.txtSpeed = 15;
   mcTachometer.mcArrow._rotation = 0;
   mcTachometer.mcArrow.gotoAndStop(1);
   carPartSign.gotoAndStop(2);
   curCarPart = 0;
   assemblingCar._visible = false;
}
function checkMultiball()
{
   var _loc1_ = 0;
   while(_loc1_ <= 3)
   {
      if(arrMultiballConditions[_loc1_] != 1)
      {
         break;
      }
      _loc1_ = _loc1_ + 1;
   }
   if(_loc1_ >= 4)
   {
      if(ballsLeft <= 3)
      {
         addBall();
         sndBonus.start();
         multiballLight.gotoAndPlay("ON");
         mcHighest.mcMultiball.gotoAndPlay(1);
         lockPlunger = true;
         setTimeout(pushBall,1900);
         setTimeout(launchSecondBall,3400);
      }
      delete arrMultiballConditions;
      arrMultiballConditions = new Array(0,0,0,0);
      setTimeout(clearStripLights,1000);
      borderLights.gotoAndPlay(1);
   }
}
function launchSecondBall()
{
   setTimeout(ulockPlunger,1500);
   plunger1.charge();
   plunger1.onEnterFrame = function()
   {
      if(this.mcSpring._currentframe == this.lastFrame)
      {
         this.launch();
         delete this.onEnterFrame;
      }
   };
}
function ulockPlunger()
{
   lockPlunger = false;
}
function incrementMultiplier()
{
   if(obj.location != "table")
   {
      sndRev.start();
   }
   if(scoreMultiplier < 5)
   {
      eval("mulLight" + scoreMultiplier + "X").gotoAndStop("OFF");
      scoreMultiplier++;
      eval("mulLight" + scoreMultiplier + "X").gotoAndPlay("ON");
   }
}
function activateSpeedBonus()
{
   if(speedBonusState < 6)
   {
      blnSpeedBonus = true;
      speedBonusState++;
      speedLight.txtSpeed.text = 15 + 10 * speedBonusState;
      speedLight.gotoAndPlay("ON");
      mcHighest.mcBonus.gotoAndPlay(1);
      if(speedBonusState != 1)
      {
         mcTachometer.mcArrow._rotation = 30 * speedBonusState;
      }
      mcTachometer.mcArrow.gotoAndPlay(2);
      borderLights.gotoAndPlay(1);
      addScore(null,(15 + 10 * speedBonusState) * 100);
      setTimeout(resetSpeedBonus,5000);
      sndBonus.start();
   }
}
function resetSpeedBonus()
{
   blnSpeedBonus = false;
}
function pickCarPart()
{
   if(curCarPart < 5)
   {
      curCarPart++;
      carPartSign.gotoAndStop(1);
      if(curCarPart < 5)
      {
         setTimeout(carPartSign,"gotoAndStop",1200,curCarPart + 2);
      }
      carTransition.gotoAndPlay(2);
      carTransition.carPart.gotoAndStop(curCarPart);
      sndBonus.start();
   }
}
function attachCarDetail()
{
   assemblingCar._visible = true;
   assemblingCar.gotoAndStop(curCarPart);
   assemblingCar.blink.gotoAndPlay(1);
   if(curCarPart == 5)
   {
      addBall();
      borderLights.gotoAndPlay(1);
      assemblingCar.bonusBall.gotoAndPlay(2);
   }
}
function deadAreaOver(obj)
{
   trace("dead area " + obj._name);
   var _loc2_ = 0;
   while(_loc2_ < arrBalls.length)
   {
      if(arrBalls[_loc2_] == obj)
      {
         arrBalls[_loc2_].removeMovieClip();
         arrBalls.splice(_loc2_,1);
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc3_;
   if(arrBalls.length == 0)
   {
      if(blnTilt)
      {
         blnTilt = false;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            arrNudgeTime[_loc3_] = 0;
            _loc3_ = _loc3_ + 1;
         }
         mcScoreCover.gotoAndStop(1);
         txtScore.text = this.score;
      }
      if(ballsLeft > 0)
      {
         if(arrBalls.length == 0)
         {
            clearLights();
         }
         pushBall();
      }
      else
      {
         trace("\t\tGAME OVER");
         sndCarClose.start();
         startFranticLights();
         mcInfoDisplayer.gotoAndStop("animation");
         setTimeout(stopFranticLights,2000);
      }
   }
   if(arrBalls.length <= 1)
   {
      multiballLight.gotoAndStop("OFF");
   }
}
function enterRightStartOver(obj)
{
   obj.location = "rightRamp";
   sndSkidding.start();
}
function enterLeftLOver(obj)
{
   obj.location = "leftRamp";
   if(arrMultiballConditions[0] == 0)
   {
      arrMultiballConditions[0] = 1;
      checkMultiball();
      leftLongStrip.gotoAndPlay(1);
   }
   obj.rampEnterPoint = "enterLeftLOver";
}
function enterLeftCOver(obj)
{
   obj.location = "leftRamp";
   obj.rampEnterPoint = "enterLeftCOver";
}
function enterRightROver(obj)
{
   obj.location = "rightRamp";
   if(arrMultiballConditions[3] == 0)
   {
      arrMultiballConditions[3] = 1;
      checkMultiball();
      rightLongStrip.gotoAndPlay(1);
   }
   obj.rampEnterPoint = "enterRightROver";
}
function enterMLOver(obj)
{
   obj.location = "MRamp";
   obj.rampEnterPoint = "enterMLOver";
}
function enterMROver(obj)
{
   obj.location = "MRamp";
   obj.rampEnterPoint = "enterMROver";
}
function enterCenterLOver(obj)
{
   obj.location = "centerRamp";
   obj.rampEnterPoint = "enterCenterLOver";
}
function enterCenterROver(obj)
{
   obj.location = "centerRamp";
   obj.rampEnterPoint = "enterCenterROver";
}
function enterLeftTLoopOver(obj)
{
   obj.location = "leftTLoopRamp";
   obj.rampEnterPoint = "enterLeftTLoopOver";
}
function enterRightTLoopOver(obj)
{
   obj.location = "rightTLoopRamp";
   obj.rampEnterPoint = "enterRightTLoopOver";
}
function enterLeftBLoopOver(obj)
{
   obj.location = "leftBLoopRamp";
   var _loc3_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
   var _loc2_;
   if(_loc3_ < 11)
   {
      _loc2_ = 11 / _loc3_;
      obj.vX *= _loc2_;
      obj.vY *= _loc2_;
   }
   obj.rampEnterPoint = "enterLeftBLoopOver";
}
function enterRightBLoopOver(obj)
{
   obj.location = "rightBLoopRamp";
   var _loc3_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
   var _loc2_;
   if(_loc3_ < 11)
   {
      _loc2_ = 11 / _loc3_;
      obj.vX *= _loc2_;
      obj.vY *= _loc2_;
   }
   obj.rampEnterPoint = "enterRightBLoopOver";
}
function leaveLeftLOver(obj)
{
   if(obj.rampEnterPoint != "enterLeftLOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveLeftROver(obj)
{
   if(obj.rampEnterPoint != "enterLeftCOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
   obj.vX *= random(80) / 100 + 0.6;
}
function leaveRightLOver(obj)
{
   if(!obj.blnLaunching)
   {
      incrementMultiplier();
   }
   else
   {
      blnLaunching = false;
   }
   obj.location = "table";
   obj.vX *= random(80) / 100 + 0.6;
}
function leaveRightROver(obj)
{
   if(obj.rampEnterPoint != "enterRightROver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveMLOver(obj)
{
   if(obj.rampEnterPoint != "enterMLOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveMROver(obj)
{
   if(obj.rampEnterPoint != "enterMROver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveCenterLOver(obj)
{
   if(obj.rampEnterPoint != "enterCenterLOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveCenterROver(obj)
{
   if(obj.rampEnterPoint != "enterCenterROver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
}
function leaveLeftTLoopOver(obj)
{
   obj.location = "table";
}
function leaveRightTLoopOver(obj)
{
   obj.location = "table";
}
function leaveLeftBLoopOver(obj)
{
   if(obj.rampEnterPoint != "enterLeftBLoopOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
   activateSpeedBonus();
}
function leaveRightBLoopOver(obj)
{
   if(obj.rampEnterPoint != "enterRightBLoopOver")
   {
      incrementMultiplier();
   }
   obj.location = "table";
   pickCarPart();
}
function speedMOverOver(obj)
{
   var _loc3_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
   var _loc2_;
   if(_loc3_ < 10)
   {
      _loc2_ = 10 / _loc3_;
      obj.vX *= _loc2_;
      obj.vY *= _loc2_;
   }
}
function outOver(obj)
{
   deadAreaOver(obj);
}
function topOutOverOver(obj)
{
   outOver(obj);
}
function leftOutOverOver(obj)
{
   outOver(obj);
}
function rightOutOverOver(obj)
{
   outOver(obj);
}
function plunger1Launch(obj)
{
   plungObstacle.blnEnabled = false;
   setTimeout(restorePlungObstacle,100);
   sndCarClose.start();
   obj.blnLaunching = true;
}
function restorePlungObstacle()
{
   plungObstacle.blnEnabled = true;
}
function bumperHit(obj)
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(obj.vX + obj.vY < 6)
   {
      _loc4_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
      _loc2_ = 0.8 + random(400) * 0.001;
      _loc3_ = 6 / _loc4_;
      obj.vX = obj.vX * _loc3_ * _loc2_;
      obj.vY = obj.vY * _loc3_ * _loc2_;
   }
   obj.vX *= 1.2;
   obj.vY *= 1.2;
   if(sndCarClose.position == 0 || sndCarClose.position == sndCarClose.duration)
   {
      sndCarClose.start();
   }
}
function leftBumperHit(obj)
{
   if(arrMultiballConditions[1] == 0)
   {
      arrMultiballConditions[1] = 1;
      checkMultiball();
      leftStrip.gotoAndPlay(1);
   }
   bumperHit(obj);
}
function rightBumperHit(obj)
{
   if(arrMultiballConditions[2] == 0)
   {
      arrMultiballConditions[2] = 1;
      checkMultiball();
      rightStrip.gotoAndPlay(1);
   }
   bumperHit(obj);
}
function centerBumperHit(obj)
{
   bumperHit(obj);
}
paramXML = new XML("<components proper=\"true\"><LLoopObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></LLoopObst><MLObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></MLObst><MRampBottom type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>MRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></MRampBottom><MRampTopL type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>MRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></MRampTopL><MRampTopR type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>MRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></MRampTopR><RLoopObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></RLoopObst><ballEmitter1 type=\"BallEmitter\"><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></ballEmitter1><centerLObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerLObst><centerObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerObst><centerRObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerRObst><centerRampBottom type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>centerRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerRampBottom><centerRampTopL type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>centerRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerRampTopL><centerRampTopR type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>centerRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerRampTopR><deadArea type=\"RollOver\"><location>everywhere</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></deadArea><enterCenterL type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterCenterL><enterCenterR type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterCenterR><enterLeftBLoop type=\"RollOver\"><location>leftTLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterLeftBLoop><enterLeftC type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterLeftC><enterLeftL type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterLeftL><enterLeftTLoop type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterLeftTLoop><enterML type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterML><enterMR type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterMR><enterRightBLoop type=\"RollOver\"><location>rightTLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterRightBLoop><enterRightR type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterRightR><enterRightStart type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterRightStart><enterRightTLoop type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterRightTLoop><greenBumper1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper1><greenBumper2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper2><greenBumper3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper3><greenBumper4 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper4><greenBumper5 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper5><greenBumper6 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper6><greenBumper7 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper7><greenBumper8 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></greenBumper8><launchInner type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></launchInner><launchOuter type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></launchOuter><leaveCenterL type=\"RollOver\"><location>centerRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveCenterL><leaveCenterR type=\"RollOver\"><location>centerRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveCenterR><leaveLeftBLoop type=\"RollOver\"><location>leftBLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveLeftBLoop><leaveLeftL type=\"RollOver\"><location>leftRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveLeftL><leaveLeftR type=\"RollOver\"><location>leftRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveLeftR><leaveLeftTLoop type=\"RollOver\"><location>leftTLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveLeftTLoop><leaveML type=\"RollOver\"><location>MRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveML><leaveMR type=\"RollOver\"><location>MRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveMR><leaveRightBLoop type=\"RollOver\"><location>rightBLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveRightBLoop><leaveRightL type=\"RollOver\"><location>rightRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveRightL><leaveRightR type=\"RollOver\"><location>rightRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveRightR><leaveRightTLoop type=\"RollOver\"><location>rightTLoopRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveRightTLoop><leftBLoopRampB type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftBLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBLoopRampB><leftBLoopRampT type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftBLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBLoopRampT><leftBrd1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd1><leftBrd2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd2><leftBumper type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBumper><leftFlipper type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>true</blnLeft><flipSpeed>13</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftFlipper><leftFlipper2 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>true</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftFlipper2><leftFlipper3 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>true</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftFlipper3><leftFlipper4 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>true</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftFlipper4><leftGroove type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftGroove><leftObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftObst><leftOutOver type=\"RollOver\"><location>everywhere</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftOutOver><leftRampBottom type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftRampBottom><leftRampTopL type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftRampTopL><leftRampTopR type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftRampTopR><leftTLoopRampB type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftTLoopRampB><leftTLoopRampT1 type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftTLoopRampT1><leftTLoopRampT2 type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>leftTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftTLoopRampT2><mid1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid1><mid2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid2><mid3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid3><plungObstacle type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></plungObstacle><plunger1 type=\"Plunger\"><maxSpeed>15</maxSpeed><chargeTime>400</chargeTime><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></plunger1><rightBLoopRampB type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>rightBLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBLoopRampB><rightBLoopRampT type=\"Obstacle\"><YReflectance>0.01</YReflectance><XReflectance>1</XReflectance><location>rightBLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBLoopRampT><rightBrd1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBrd1><rightBrd2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBrd2><rightBumper type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBumper><rightFlipper type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>false</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper><rightFlipper2 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>false</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper2><rightFlipper3 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>false</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper3><rightFlipper4 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.15707963267949</deviation><amplitude>27</amplitude><flipperLength>53</flipperLength><blnLeft>false</blnLeft><flipSpeed>12</flipSpeed><pivotRadius>5</pivotRadius><outwardCorrection>0.261799387799149</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper4><rightGroove type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightGroove><rightObst type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightObst><rightOutOver type=\"RollOver\"><location>everywhere</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightOutOver><rightRampBottom type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightRampBottom><rightRampTopL type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightRampTopL><rightRampTopR type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightRampTopR><rightTLoopRampB type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightTLoopRampB><rightTLoopRampT1 type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightTLoopRampT1><rightTLoopRampT2 type=\"Obstacle\"><YReflectance>0.07</YReflectance><XReflectance>1</XReflectance><location>rightTLoopRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightTLoopRampT2><speedMOver type=\"RollOver\"><location>MRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></speedMOver><topBrd type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topBrd><topOutOver type=\"RollOver\"><location>everywhere</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topOutOver><valve type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></valve><yellowBumper1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper1><yellowBumper2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper2><yellowBumper3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper3><yellowBumper4 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper4><yellowBumper5 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper5><yellowBumper6 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper6><yellowBumper7 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper7><yellowBumper8 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></yellowBumper8></components>");
XMLexists = true;
paramXML.ignoreWhite = true;
paramXML.loaded = true;
paramXML.onLoad(true);
paramXML.onLoad = function()
{
   if(paramXML.firstChild.attributes.proper != "true")
   {
      XMLexists = false;
   }
};
var arrProperties = new Array();
var arrComments = new Array();
var arrTypes = new Array();
arrProperties.Plunger = new Array();
arrComments.Plunger = new Array();
arrTypes.Plunger = new Array();
with(arrProperties.Plunger)
{
   push("maxSpeed");
   push("chargeTime");
}
with(arrComments.Plunger)
{
   push("Maximal speed that the ball can be launched with");
   push("Time of spring charging");
}
with(arrTypes.Plunger)
{
   push("Number");
   push("Number");
}
arrProperties.Obstacle = new Array();
arrComments.Obstacle = new Array();
arrTypes.Obstacle = new Array();
with(arrProperties.Obstacle)
{
   push("YReflectance");
   push("XReflectance");
   push("location");
   push("ySpeedThreshold");
}
with(arrComments.Obstacle)
{
   push("Reflectance coefficient for the ortogonal constituent (to the reflective surface).");
   push("Reflectance coefficient for the longitudinal constituent (to the reflective surface).");
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("Due to rolling on an obstacle concerning by the Engine as a set of collisions it\'s necessary to specify threshold of ortogonal constituent of a ball when the score for collision will be added. Recomended value 0.7.");
}
with(arrTypes.Obstacle)
{
   push("Number");
   push("Number");
   push("String");
   push("Number");
}
arrProperties.Flipper = new Array();
arrComments.Flipper = new Array();
arrTypes.Flipper = new Array();
with(arrProperties.Flipper)
{
   push("YReflectance");
   push("XReflectance");
   push("location");
   push("deviation");
   push("amplitude");
   push("flipperLength");
   push("blnLeft");
   push("flipSpeed");
   push("pivotRadius");
   push("outwardCorrection");
}
with(arrComments.Flipper)
{
   push("Reflectance coefficient for the ortogonal constituent (to the reflective surface).");
   push("Reflectance coefficient for the longitudinal constituent (to the reflective surface).");
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("The closer the collision to the pivot of the flipper the steeper the trajectory is. This parameter regulates this steepness. With \'\'outwardCorrection\'\' parameter it sets the ball direction.");
   push("Amplitude of flipper deflection. Up deflection is equal to down.");
   push("Length of the flipper in pixels");
   push("Is \'\'true\'\' if flipper works as the left flipper, otherwise is \'\'false\'\' ");
   push("Maximum speed that the ball could be launch with (in pixels per calc. timeout).");
   push("Radius of the pivot to consider flipper thickness");
   push("Optional correction. The more the value is the more the ball\'s deviation to the opposite side will be. With \'\'deviation\'\' parameter it sets the ball direction.");
}
with(arrTypes.Flipper)
{
   push("Number");
   push("Number");
   push("String");
   push("Number");
   push("Number");
   push("Number");
   push("Boolean");
   push("Number");
   push("Number");
   push("Number");
}
arrProperties.Spinner = new Array();
arrComments.Spinner = new Array();
arrTypes.Spinner = new Array();
with(arrProperties.Spinner)
{
   push("location");
   push("rotationScore");
   push("agility");
   push("decaySpeed");
   push("animationFrames");
}
with(arrComments.Spinner)
{
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("Score added for each rotaion of the spinner, unlike \'activateScore\' parameter that adds score only once.");
   push("The ratio of spinning speed to velocity of the ball.");
   push("Describes how soon the spinner will stop. The more the value the less time the spinner will rotate.");
   push("Number of frames in teh spinner animation movie");
}
with(arrTypes.Spinner)
{
   push("String");
   push("Number");
   push("Number");
   push("Number");
   push("Number");
}
arrProperties.Hole = new Array();
arrComments.Hole = new Array();
arrTypes.Hole = new Array();
with(arrProperties.Hole)
{
   push("location");
   push("blnInlet");
   push("blnOutlet");
   push("departureHole");
   push("blnTimeoutRelease");
   push("departureTimeout");
   push("departureSpeed");
   push("holeRadius");
   push("blnUseLaunchVector");
   push("maxSpeed");
}
with(arrComments.Hole)
{
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("Defines whether the hole will be work as an inlet hole.");
   push("Defines whether the hole will be work as an outlet hole.");
   push("Name of the hole that the ball will be launched from having hit this hole. It can be the name of this hole.");
   push("If \'true\' the ball will be released after the expiration of timeout. Otherwise the \'release\' function should be used on some event.");
   push("timeout after the expiration of which a ball will be lauched.");
   push("The speed that a ball will be lauched with.");
   push("Radius of the round area that center of a ball must hit to begin rolling into the hole.");
   push("If \'true\' the ball will be launched in the direction that mcLaunchVector clip defines");
   push("Max speed that ball can have to still hit the hole. If it has the greater speed it will pass by.");
}
with(arrTypes.Hole)
{
   push("String");
   push("Boolean");
   push("Boolean");
   push("String");
   push("Boolean");
   push("Number");
   push("Number");
   push("Number");
   push("Boolean");
   push("Number");
}
arrProperties.Saucer = new Array();
arrComments.Saucer = new Array();
arrTypes.Saucer = new Array();
with(arrProperties.Saucer)
{
   push("location");
   push("blnSaveDirection");
   push("blnUseLaunchVector");
   push("launchSpeed");
   push("releaseWeaken");
   push("blnTimeoutRelease");
   push("timeOut");
   push("maxSpeed");
   push("blnAllowKnockOut");
}
with(arrComments.Saucer)
{
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("If \'true\' a ball will be launched in the same direction it have come in.");
   push("If \'true\' the ball will be launched in the direction that mcLaunchVector clip defines");
   push("Launch speed.");
   push("The ratio of launch speed to entrance speed.");
   push("If \'true\' the ball will be released after the expiration of timeout. Otherwise the \'release\' function should be defined and used on some event.");
   push("timeout after the expiration of which a ball will be lauched.");
   push("Max speed that ball can have to still hit the hole. If it has the greater speed it will pass by.");
   push("Allow the locked ball to be knocked out from the soucer by another abll otherwise it would stay on the place");
}
with(arrTypes.Saucer)
{
   push("String");
   push("Boolean");
   push("Boolean");
   push("Number");
   push("Number");
   push("Boolean");
   push("Number");
   push("Number");
   push("Boolean");
}
arrProperties.RollOver = new Array();
arrComments.RollOver = new Array();
arrTypes.RollOver = new Array();
with(arrProperties.RollOver)
{
   push("location");
   push("blnOnLeaving");
}
with(arrComments.RollOver)
{
   push("Specifies what location of ball should the obstacle respond to. Used in ramp design.");
   push("If is set to \'true\' the Over action will execute after leaving the area. Otherwise it occures on entering the area.");
}
with(arrTypes.RollOver)
{
   push("String");
   push("Boolean");
}
var gameInterval = 13;
var updateTurns = 2;
var ballR = 9;
var gravity = 0.14;
var XNudgeAmp = 8;
var YNudgeAmp = 6;
var absMaxSpeed = 22;
var startSlowingAt = 16;
var slowingAccel = 0.02;
var slowHalfInt = (absMaxSpeed - startSlowingAt) / 2;
var blnNudge = false;
var blnTilt = false;
var arrNudgeTime = new Array();
var arrNudgeClips;
var arrKeyPlunger = new Array();
arrKeyPlunger.push(40);
var arrKeyLFlipper = new Array();
arrKeyLFlipper.push(37);
var arrKeyRFlipper = new Array();
arrKeyRFlipper.push(39);
var arrKeyLNudge = new Array();
var arrKeyRNudge = new Array();
var arrKeyNudge = new Array();
arrKeyNudge.push(32);
var arrRamps = new Array("centerRamp","leftRamp","rightRamp","leftTLoopRamp","leftBLoopRamp","rightTLoopRamp","rightBLoopRamp","MRamp");
var centerRampTop = new Array();
var centerRampBottom = new Array("mcCenterRamp");
var centerRampDepths = new Array(4120,1000000);
var centerRampBallDepth = 4121;
var leftRampTop = new Array();
var leftRampBottom = new Array("mcLeftRamp");
var leftRampDepths = new Array(4070,1000000);
var leftRampBallDepth = 4081;
var rightRampTop = new Array();
var rightRampBottom = new Array("mcRightRamp");
var rightRampDepths = new Array(4080,1000000);
var rightRampBallDepth = 4081;
var leftTLoopRampTop = new Array();
var leftTLoopRampBottom = new Array("mcLeftTLoopRamp");
var leftTLoopRampDepths = new Array(4050,1000000);
var leftTLoopRampBallDepth = 4051;
var leftBLoopRampTop = new Array();
var leftBLoopRampBottom = new Array("mcLeftBLoopRamp");
var leftBLoopRampDepths = new Array(4090,1000000);
var leftBLoopRampBallDepth = 4091;
var rightTLoopRampTop = new Array();
var rightTLoopRampBottom = new Array("mcRightTLoopRamp");
var rightTLoopRampDepths = new Array(4060,1000000);
var rightTLoopRampBallDepth = 4061;
var rightBLoopRamppTop = new Array();
var rightBLoopRampBottom = new Array("mcRightBLoopRamp");
var rightBLoopRampDepths = new Array(4100,1000000);
var rightBLoopRampBallDepth = 4101;
var MRampTop = new Array();
var MRampBottom = new Array("mcMRamp");
var MRampDepths = new Array(4130,1000000);
var MRampBallDepth = 4131;
createSound("sndBumper1",100,false);
createSound("sndBumper2",60,false);
createSound("sndFlipper1",100,false);
createSound("sndFlipper2",50,false);
createSound("sndHit",100,false);
createSound("sndKicker",100,false);
createSound("sndLaunch",100,false);
createSound("sndLoad",100,false);
createSound("sndTarget",100,false);
createSound("sndSpring",100,false);
createSound("sndMultiball",100,false);
createSound("sndSavingGrace",100,false);
createSound("sndSkidding",65,false);
createSound("sndRev",100,false);
createSound("sndBonus",100,false);
createSound("sndCarClose",100,false);
var deffaultSound = sndHit;
var ballsLeft = 4;
var ballNumber = 4;
var lastBallY = 60;
var ballInterval = 20;
var blnFranticLights = false;
var posInt = null;
var scoreMultiplier = 1;
var arrMultiballConditions = new Array(0,0,0,0);
var lockPlunger = false;
var blnSpeedBonus = false;
var bonusSpeed = 8;
var speedBonusState = 0;
var curCarPart = 0;
