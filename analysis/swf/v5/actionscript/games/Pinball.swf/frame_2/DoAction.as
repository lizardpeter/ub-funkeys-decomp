function initNudgeClips()
{
   arrNudgeClips = new Array(mcBackground,mcBigCar,mcHighest,txtScore,mcBallsHolder,switchBonusLight,mulLight1X,mulLight2X,mulLight4X,mcBottomRampBottom,mcTopRampBottom,mcBottomRampTop,aroundBendLight,garageLight,loopLight,leftBumperGlow,centerBumperGlow,rightBumperGlow,plunger1.mcSpring);
   var i = 1;
   while(i <= 5)
   {
      arrNudgeClips.push(eval("targetLight" + i));
      arrNudgeClips.push(eval("letterLight" + i));
      arrNudgeClips.push(eval("letterLight" + (5 + i)));
      arrNudgeClips.push(eval("switchLight" + i));
      arrNudgeClips.push(eval("target" + i + ".mcTargetAnimation"));
      i++;
   }
   var arrObsNames = new Array(topIsland1,topIsland2,topIsland3,leftBumper,centerBumper,rightBumper,rightKicker,leftKicker);
   var i = 0;
   while(i < arrObsNames.length)
   {
      arrNudgeClips.push(eval(arrObsNames[i] + ".mcHitAnimation"));
      i++;
   }
   arrNudgeClips.push(rightGroove.mcAnimation,leftGroove.mcAnimation,rightBlocker.mcAnimation,leftBlocker.mcAnimation,leftIsland.mcAnimation,rightIsland.mcAnimation,rightIsland.mcGate,mid5.mcAnimation,mid2.mcAnimation,leftFlipper.mcFlipperAnimation,rightFlipper.mcFlipperAnimation,rightFlipper2.mcFlipperAnimation,LTSpinner.mcSpinAnimation,RTSpinner.mcSpinAnimation,LBSpinner.mcSpinAnimation,RBSpinner.mcSpinAnimation,curvyTarget.mcTargetAnimation,yieldTarget.mcTargetAnimation,curvyShadow,yieldShadow);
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
      mcInfoDisplayer.tmpFrame = mcInfoDisplayer._currentframe;
      mcInfoDisplayer.gotoAndStop("tilt");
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
   centerBumper.sound = sndBumper2;
   rightBumper.sound = sndBumper1;
   leftKicker.sound = sndKicker;
   rightKicker.sound = sndKicker;
   target1.sound = sndHit;
   target2.sound = sndHit;
   target3.sound = sndHit;
   target4.sound = sndHit;
   target5.sound = sndHit;
   leftBumper.constantSound = true;
   centerBumper.constantSound = true;
   rightBumper.constantSound = true;
   leftKicker.constantSound = true;
   rightKicker.constantSound = true;
   target1.constantSound = true;
   target2.constantSound = true;
   target3.constantSound = true;
   target4.constantSound = true;
   target5.constantSound = true;
   yieldTarget.constantSound = true;
   curvyTarget.constantSound = true;
}
function pushBall()
{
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
         this["mcBall" + _loc2_]._x += 1;
         if(_loc2_ == this.nextBall && this["mcBall" + _loc2_]._x >= this._parent.lastBallX)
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
   _loc1_.maskMC.removeMovieClip();
   _loc1_.removeMovieClip();
}
function addBall()
{
   ballNumber++;
   mcBallsHolder.attachMovie("mcPhantomBall","mcBall" + ballNumber,ballNumber,{_x:-20,_y:7});
   var obj = mcBallsHolder["mcBall" + ballNumber];
   mcBallsHolder.attachMovie("mcHolderMask","mcHolderMask" + ballNumber,1000 + ballNumber,{_x:-2,_y:-30.3});
   obj.setMask(eval("mcBallsHolder.mcHolderMask" + ballNumber));
   obj.maskMC = eval("mcBallsHolder.mcHolderMask" + ballNumber);
   obj.maxX = lastBallX - ballInterval * ballsLeft;
   ballsLeft++;
   obj.onEnterFrame = function()
   {
      this._x += 2;
      if(this._x > this.maxX)
      {
         delete this.onEnterFrame;
      }
   };
}
function assignMission()
{
   if(blnFranticLights)
   {
      setTimeout(assignMission,1000);
      return undefined;
   }
   missionState = random(3) + 1;
   if(missionState == 3 && rightBlocker.blnEnabled == true)
   {
      missionState = 2;
   }
   holeBalls = 0;
   switch(missionState)
   {
      case 1:
         mcInfoDisplayer.gotoAndStop("snowHole");
         loopLight.gotoAndPlay(1);
         break;
      case 2:
         mcInfoDisplayer.gotoAndStop("garage");
         garageLight.gotoAndPlay(1);
         rightIsland.mcGate.gotoAndPlay("closed");
         holeGate.blnEnabled = false;
         rightHole.blnEnabled = true;
         break;
      case 3:
         mcInfoDisplayer.gotoAndStop("aroundBend");
         aroundBendLight.gotoAndPlay(1);
      default:
         return;
   }
}
function leftHoleHit(obj)
{
   if(missionState == 1)
   {
      holeBalls++;
      if(holeBalls == 1)
      {
         addBall();
         setTimeout(this,"pushBall",1700);
      }
      else if(holeBalls == 2)
      {
         missionState = 0;
         mcInfoDisplayer.gotoAndStop("multiball");
         sndMultiball.start(0,1);
         mcSideBands.gotoAndPlay(2);
         mcHighest.mcMultiball.gotoAndPlay(1);
         loopLight.gotoAndStop(1);
         setTimeout(leftHole,"release",1500);
         setTimeout(leftHole,"release",3300);
         setTimeout(this,"assignMission",random(7) * 10000 + 9000);
      }
   }
   else
   {
      setTimeout(leftHole,"release",1000);
   }
   startCarAnimation();
   setTimeout(stopCarAnimation,2000);
}
function leftHoleRelease(obj)
{
   holeBalls--;
}
function rightHoleHit(obj)
{
   if(missionState == 2)
   {
      holeBalls++;
      if(rightHole.arrStoredBalls.length == 1)
      {
         addBall();
         setTimeout(this,"pushBall",1700);
      }
      else if(rightHole.arrStoredBalls.length >= 2)
      {
         missionState = 0;
         mcInfoDisplayer.gotoAndStop("multiball");
         sndMultiball.start(0,1);
         mcSideBands.gotoAndPlay(2);
         mcHighest.mcMultiball.gotoAndPlay(1);
         setTimeout(mcInfoDisplayer,gotoAndStop,4000,"animation");
         holeGate.blnEnabled = true;
         rightHole.blnEnabled = false;
         garageLight.gotoAndStop(1);
         setTimeout(rightHole,"release",1500);
         setTimeout(rightHole,"release",2700);
         setTimeout(this,"assignMission",random(7) * 10000 + 9000);
      }
   }
   else
   {
      setTimeout(rightHole,"release",1000);
   }
   startCarAnimation();
   setTimeout(stopCarAnimation,2000);
}
function rightHoleRelease(obj)
{
   holeBalls--;
   if(holeBalls == 0)
   {
      setTimeout(rightIsland.mcGate,"gotoAndPlay",600,"open");
   }
}
function bendOverOver(obj)
{
   trace("bendOverOver");
   if(missionState == 3)
   {
      trace("bendOverOver1");
      if(obj.vX > 0)
      {
         trace("bendOverOver2");
         missionState = 0;
         rightBlocker.mcAnimation.gotoAndStop("closed");
         rightBlocker.blnEnabled = true;
         leftBlocker.mcAnimation.gotoAndStop("closed");
         leftBlocker.blnEnabled = true;
         aroundBendLight.gotoAndStop(1);
         mcInfoDisplayer.gotoAndStop("savingGrace");
         sndSavingGrace.start(0,1);
         mcSideBands.gotoAndPlay(2);
         setTimeout(mcInfoDisplayer,gotoAndStop,4000,"animation");
         setTimeout(this,"assignMission",random(7) * 10000 + 9000);
      }
   }
   startCarAnimation();
   setTimeout(stopCarAnimation,2000);
}
function startCarAnimation()
{
   mcBigCar.gotoAndPlay(1);
   mcBigCar.mcRWheel.gotoAndPlay(1);
   mcBigCar.mcLWheel.gotoAndPlay(1);
   mcMarks.gotoAndPlay(1);
}
function stopCarAnimation()
{
   mcBigCar.gotoAndStop(1);
   mcBigCar.mcRWheel.gotoAndStop(1);
   mcBigCar.mcLWheel.gotoAndStop(1);
   mcMarks.gotoAndStop(1);
}
function startFranticLights()
{
   var i;
   var j;
   blnFranticLights = true;
   lighTextPos = 0;
   franticSwitchPos = 0;
   i = 1;
   while(i <= 5)
   {
      eval("targetLight" + i).gotoAndPlay(1);
      eval("targetLight" + i).gotoAndPlay(1);
      eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_off");
      eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_off");
      eval("switchLight" + i).gotoAndStop("OFF");
      i++;
   }
   posInt = setInterval(this,"switchFranticLetter",360);
   rightBumperGlow.gotoAndPlay(1);
   leftBumperGlow.gotoAndPlay(1);
   centerBumperGlow.gotoAndPlay(1);
   mulLight1X.gotoAndPlay(1);
   mulLight2X.gotoAndPlay(1);
   mulLight4X.gotoAndPlay(1);
   mcSideBands.gotoAndPlay(2);
   loopLight.gotoAndPlay(1);
   loopLight.cacheAsBitmap = false;
   garageLight.gotoAndPlay(1);
   garageLight.cacheAsBitmap = false;
   aroundBendLight.gotoAndPlay(1);
   aroundBendLight.cacheAsBitmap = false;
   mcBigCar.gotoAndPlay(1);
   mcBigCar.mcRWheel.gotoAndPlay(1);
   mcBigCar.mcLWheel.gotoAndPlay(1);
   mcMarks.gotoAndPlay(1);
   rightBlocker.mcAnimation.gotoAndPlay("closed");
   leftBlocker.mcAnimation.gotoAndPlay("closed");
   var j = 1;
   while(j <= 5)
   {
      eval("target" + i).mcTargetAnimation.gotoAndPlay("up");
      j++;
   }
   topIsland1.mcHitAnimation.gotoAndPlay(1);
   topIsland2.mcHitAnimation.gotoAndPlay(1);
   topIsland3.mcHitAnimation.gotoAndPlay(1);
}
function stopFranticLights()
{
   if(blnPause)
   {
      return undefined;
   }
   blnFranticLights = false;
   i = 1;
   while(i <= 5)
   {
      if(targetBonusState == 1)
      {
         if(arrHitTargets[i] == 1)
         {
            eval("targetLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_on");
            eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_on");
         }
         else
         {
            eval("targetLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_off");
            eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_off");
         }
         eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_off");
      }
      else if(targetBonusState == 2)
      {
         eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_on");
         if(arrHitTargets[i] == 1)
         {
            eval("targetLight" + i).gotoAndStop(lightText2.charAt(i - 1) + "_on");
            eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_on");
         }
         else
         {
            eval("targetLight" + i).gotoAndStop(lightText2.charAt(i - 1) + "_off");
            eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_off");
         }
      }
      else
      {
         eval("targetLight" + i).gotoAndStop(lightText2.charAt(i - 1) + "_on");
         eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_on");
         eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_on");
      }
      if(i <= 4)
      {
         if(arrSwitchLights[i] == 1)
         {
            eval("switchLight" + i).gotoAndStop("ON");
         }
         else
         {
            eval("switchLight" + i).gotoAndStop("OFF");
         }
      }
      i++;
   }
   clearInterval(posInt);
   eval("mulLight" + targetBonusState + "X").gotoAndStop("ON");
   rightBumperGlow.gotoAndStop(1);
   leftBumperGlow.gotoAndStop(1);
   centerBumperGlow.gotoAndStop(1);
   mulLight1X.gotoAndStop(1);
   mulLight2X.gotoAndStop(1);
   mulLight4X.gotoAndStop(1);
   eval("mulLight" + targetBonusState + "X").gotoAndPlay("ON");
   mcSideBands.gotoAndStop(1);
   loopLight.gotoAndStop(1);
   loopLight.cacheAsBitmap = true;
   garageLight.gotoAndStop(1);
   garageLight.cacheAsBitmap = true;
   aroundBendLight.gotoAndStop(1);
   aroundBendLight.cacheAsBitmap = true;
   switch(missionState)
   {
      case 1:
         loopLight.gotoAndPlay(1);
         break;
      case 2:
         garageLight.gotoAndPlay(1);
         break;
      case 3:
         aroundBendLight.gotoAndPlay(1);
   }
   mcBigCar.gotoAndStop(1);
   mcBigCar.mcRWheel.gotoAndStop(1);
   mcBigCar.mcLWheel.gotoAndStop(1);
   mcMarks.gotoAndStop(1);
   rightBlocker.mcAnimation.gotoAndStop("open");
   leftBlocker.mcAnimation.gotoAndStop("open");
   var j = 1;
   while(j <= 5)
   {
      if(arrHitTargets[i] == 1)
      {
         eval("target" + j).mcTargetAnimation.gotoAndStop("down");
      }
      else
      {
         eval("target" + j).mcTargetAnimation.gotoAndStop("up");
      }
      j++;
   }
   topIsland1.mcHitAnimation.gotoAndStop(1);
   topIsland2.mcHitAnimation.gotoAndStop(1);
   topIsland3.mcHitAnimation.gotoAndStop(1);
   if(score != 0)
   {
      mcInfoDisplayer.gotoAndStop("animation");
      _parent.setScore(score);
      _parent.gameOver();
      gotoAndStop("gameEndFrame");
   }
}
function switchFranticLetter()
{
   eval("letterLight" + lighTextPos).gotoAndStop(lightText1.charAt(lighTextPos - 1) + "_off");
   eval("letterLight" + (5 + lighTextPos)).gotoAndStop(lightText2.charAt(lighTextPos - 1) + "_off");
   lighTextPos++;
   lighTextPos %= 6;
   eval("letterLight" + lighTextPos).gotoAndStop(lightText1.charAt(lighTextPos - 1) + "_on");
   eval("letterLight" + (5 + lighTextPos)).gotoAndStop(lightText2.charAt(lighTextPos - 1) + "_on");
   eval("switchLight" + franticSwitchPos).gotoAndStop("off");
   franticSwitchPos++;
   franticSwitchPos %= 5;
   eval("switchLight" + franticSwitchPos).gotoAndStop("on");
}
function finish1SpeedLoop()
{
   if(targetBonusState == 2)
   {
      var i = 1;
      while(i <= 5)
      {
         eval("targetLight" + i).gotoAndStop(lightText2.charAt(i - 1) + "_off");
         i++;
      }
   }
}
function finish1RacerLoop()
{
   if(targetBonusState == 4)
   {
      var i = 1;
      while(i <= 5)
      {
         eval("targetLight" + i).gotoAndStop(lightText2.charAt(i - 1) + "_on");
         i++;
      }
   }
}
function scenarioInit()
{
   leftBlocker.blnEnabled = false;
   rightBlocker.blnEnabled = false;
   rightHole.blnEnabled = false;
   delete arrHitTargets;
   arrHitTargets = new Array(0,0,0,0,0,0);
   hitTargets = 0;
   delete arrSwitchLights;
   arrSwitchLights = new Array(0,0,0,0,0);
   switchLights = 0;
   ballsLeft = 5;
   ballNumber = 5;
   var _loc2_;
   if(mcBallsHolder.mcBall1 == undefined)
   {
      _loc2_ = 1;
      while(_loc2_ <= 5)
      {
         mcBallsHolder.attachMovie("mcPhantomball","mcBall" + _loc2_,_loc2_,{_x:lastBallX + 20 * (_loc2_ - 1),_y:9});
         _loc2_ = _loc2_ + 1;
      }
   }
   initNudgeClips();
   var _loc5_ = arrComponents.length;
   var _loc1_;
   _loc1_ = 0;
   while(_loc1_ < _loc5_)
   {
      if(arrComponents[_loc1_]._name == "enterBRamp" || arrComponents[_loc1_]._name == "leaveBRamp" || arrComponents[_loc1_]._name == "enterTRamp" || arrComponents[_loc1_]._name == "leaveTRamp")
      {
      }
      _loc1_ = _loc1_ + 1;
   }
   trace(arrComponents);
   yieldTarget.activateScore = 500;
   yieldTarget.frontDepth = yieldTarget.getDepth();
   curvyTarget.activateScore = 500;
   curvyTarget.frontDepth = yieldTarget.getDepth();
}
function clearLights()
{
   targetBonusState = 1;
   delete arrHitTargets;
   arrHitTargets = new Array(0,0,0,0,0,0);
   hitTargets = 0;
   var i = 1;
   while(i <= 5)
   {
      eval("targetLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_off");
      eval("letterLight" + i).gotoAndStop(lightText1.charAt(i - 1) + "_off");
      eval("letterLight" + (5 + i)).gotoAndStop(lightText2.charAt(i - 1) + "_off");
      eval("target" + i).mcTargetAnimation.gotoAndStop("up");
      eval("target" + i).blnEnabled = true;
      i++;
   }
   mulLight1X.gotoAndStop("ON");
   mulLight2X.gotoAndStop("OFF");
   mulLight4X.gotoAndStop("OFF");
   rightBlocker.mcAnimation.gotoAndStop("open");
   rightBlocker.blnEnabled = false;
   leftBlocker.mcAnimation.gotoAndStop("open");
   leftBlocker.blnEnabled = false;
   if(!yieldTarget.blnEnabled)
   {
      yieldTarget.mcTargetAnimation.gotoAndStop("up");
      yieldTarget.swapDepths(yieldTarget.frontDepth);
      yieldTarget.blnEnabled = true;
      yieldAux.blnEnabled = true;
   }
   if(!curvyTarget.blnEnabled)
   {
      curvyTarget.mcTargetAnimation.gotoAndStop("up");
      curvyTarget.swapDepths(curvyTarget.frontDepth);
      curvyTarget.blnEnabled = true;
      curvyAux.blnEnabled = true;
   }
}
function hitTarget(obj, h)
{
   var tar = eval("target" + h);
   tar.mcTargetAnimation.gotoAndStop("down");
   tar.blnEnabled = false;
   sndTarget.start();
   if(arrHitTargets[h] == 0)
   {
      if(targetBonusState == 1)
      {
         eval("targetLight" + h).gotoAndStop(lightText1.charAt(h - 1) + "_on");
         eval("letterLight" + h).gotoAndStop(lightText1.charAt(h - 1) + "_on");
      }
      else if(targetBonusState == 2)
      {
         eval("targetLight" + h).gotoAndStop(lightText2.charAt(h - 1) + "_on");
         eval("letterLight" + (5 + h)).gotoAndStop(lightText2.charAt(h - 1) + "_on");
      }
      arrHitTargets[h] = 1;
      hitTargets++;
      if(hitTargets >= 5)
      {
         if(targetBonusState == 1)
         {
            targetBonusState = 2;
            var i = 1;
            while(i <= 5)
            {
               eval("target" + i).blnEnabled = true;
               eval("target" + i).mcTargetAnimation.gotoAndStop("up");
               setTimeout(eval("targetLight" + i),"gotoAndPlay",700,"S_on");
               i++;
            }
            mulLight1X.gotoAndStop("OFF");
            mulLight2X.gotoAndPlay("ON");
         }
         else if(targetBonusState == 2)
         {
            targetBonusState = 4;
            var i = 1;
            while(i <= 5)
            {
               setTimeout(eval("targetLight" + i),"gotoAndPlay",700,"R_on");
               i++;
            }
            mulLight2X.gotoAndStop("OFF");
            mulLight4X.gotoAndPlay("ON");
         }
         hitTargets = 0;
         var i = 1;
         while(i <= 5)
         {
            arrHitTargets[i] = 0;
            i++;
         }
      }
   }
}
function target1Hit(obj)
{
   hitTarget(obj,1);
}
function target2Hit(obj)
{
   hitTarget(obj,2);
}
function target3Hit(obj)
{
   hitTarget(obj,3);
}
function target4Hit(obj)
{
   hitTarget(obj,4);
}
function target5Hit(obj)
{
   hitTarget(obj,5);
}
function yieldTargetHit(obj)
{
   yieldTarget.mcTargetAnimation.gotoAndStop("down");
   if(yieldTarget.backDepth == undefined)
   {
      arrBackDepObjs.push(yieldTarget);
      yieldTarget.swapDepths(backObjDepth + arrBackDepObjs.length * 10 - 10);
      yieldTarget.backDepth = backObjDepth + arrBackDepObjs.length * 10 - 10;
   }
   else
   {
      yieldTarget.swapDepths(yieldTarget.backDepth);
   }
   yieldTarget.blnEnabled = false;
   yieldAux.blnEnabled = false;
}
function curvyTargetHit(obj)
{
   curvyTarget.mcTargetAnimation.gotoAndStop("down");
   if(curvyTarget.backDepth == undefined)
   {
      arrBackDepObjs.push(curvyTarget);
      curvyTarget.swapDepths(backObjDepth + arrBackDepObjs.length * 10 - 10);
      curvyTarget.backDepth = backObjDepth + arrBackDepObjs.length * 10 - 10;
   }
   else
   {
      curvyTarget.swapDepths(curvyTarget.backDepth);
   }
   curvyTarget.blnEnabled = false;
   curvyAux.blnEnabled = false;
}
function deadAreaOver(obj)
{
   var _loc1_ = 0;
   while(_loc1_ < arrBalls.length)
   {
      if(arrBalls[_loc1_] == obj)
      {
         arrBalls[_loc1_].removeMovieClip();
         arrBalls.splice(_loc1_,1);
         break;
      }
      _loc1_ = _loc1_ + 1;
   }
   var _loc4_;
   if(arrBalls.length - leftHole.arrStoredBalls.length - rightHole.arrStoredBalls.length <= 1)
   {
      _loc4_ = mcInfoDisplayer._currentframe;
      mcInfoDisplayer.gotoAndStop("multiball");
      if(_loc4_ == mcInfoDisplayer._currentframe)
      {
         mcInfoDisplayer.gotoAndStop("animation");
      }
      else
      {
         mcInfoDisplayer.gotoAndStop(_loc4_);
      }
   }
   var _loc2_;
   if(arrBalls.length - leftHole.arrStoredBalls.length - rightHole.arrStoredBalls.length == 0)
   {
      if(blnTilt)
      {
         blnTilt = false;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            arrNudgeTime[_loc2_] = 0;
            _loc2_ = _loc2_ + 1;
         }
         mcInfoDisplayer.gotoAndStop(mcInfoDisplayer.tmpFrame);
      }
      rightBlocker.mcAnimation.gotoAndStop("open");
      rightBlocker.blnEnabled = false;
      leftBlocker.mcAnimation.gotoAndStop("open");
      leftBlocker.blnEnabled = false;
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
         startFranticLights();
         mcInfoDisplayer.gotoAndStop("animation");
         setTimeout(stopFranticLights,2000);
      }
   }
   trace("dead area " + obj._name);
}
function enterBRampOver(obj)
{
   obj.location = "bottomRamp";
   gravity *= 1.3;
}
function enterTRampOver(obj)
{
   obj.location = "topRamp";
   gravity /= 1.3;
}
function leaveBRampOver(obj)
{
   obj.location = "table";
}
function leaveTRampOver(obj)
{
   obj.location = "bottomRamp";
}
function switchOver(obj, n)
{
   if(arrSwitchLights[n] == 0)
   {
      eval("switchLight" + n).gotoAndStop("on");
      arrSwitchLights[n] = 1;
      switchLights++;
      if(switchLights == 4 && !blnBumperBonus)
      {
         blnBumperBonus = true;
         switchBonusLight.gotoAndPlay("ON");
         mcSideBands.gotoAndPlay(2);
         setTimeout(resetSwitchBonus,10000);
         mcHighest.mcBonus.gotoAndPlay(1);
         sndMultiball.start(0,1);
      }
      addScore(obj,200);
   }
}
function resetSwitchBonus()
{
   switchLights = 0;
   blnBumperBonus = false;
   var i = 1;
   while(i <= 4)
   {
      arrSwitchLights[i] = 0;
      eval("switchLight" + i).gotoAndStop("off");
      i++;
   }
   switchBonusLight.gotoAndStop("OFF");
}
function switchOver1Over(obj)
{
   switchOver(obj,1);
}
function switchOver2Over(obj)
{
   switchOver(obj,2);
}
function switchOver3Over(obj)
{
   switchOver(obj,3);
}
function switchOver4Over(obj)
{
   switchOver(obj,4);
}
function garageOverOver(obj)
{
   if(obj.vX < 0)
   {
      addScore(obj,1000);
   }
}
function outOver(obj)
{
   var _loc1_ = mcInfoDisplayer._currentframe;
   mcInfoDisplayer.gotoAndStop("ballOut");
   setTimeout(mcInfoDisplayer,"gotoAndStop",3000,_loc1_);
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
function shiftSwitchLeft()
{
   var i = 0;
   while(i <= 4)
   {
      arrSwitchLights[i] = arrSwitchLights[i + 1];
      i++;
   }
   arrSwitchLights[4] = arrSwitchLights[0];
   var i = 1;
   while(i <= 4)
   {
      if(arrSwitchLights[i] == 1 && arrSwitchLights[i - 1] == 0)
      {
         eval("switchLight" + i).gotoAndStop("on");
      }
      if(arrSwitchLights[i] == 0 && arrSwitchLights[i - 1] == 1)
      {
         eval("switchLight" + i).gotoAndStop("off");
      }
      i++;
   }
}
function shiftSwitchRight()
{
   arrSwitchLights[0] = arrSwitchLights[4];
   var i = 3;
   while(i >= 0)
   {
      arrSwitchLights[i + 1] = arrSwitchLights[i];
      i--;
   }
   var i = 1;
   while(i <= 4)
   {
      if(arrSwitchLights[i] == 1 && arrSwitchLights[(i + 1) % 5] == 0)
      {
         eval("switchLight" + i).gotoAndStop("on");
      }
      if(arrSwitchLights[i] == 0 && arrSwitchLights[(i + 1) % 5] == 1)
      {
         eval("switchLight" + i).gotoAndStop("off");
      }
      i++;
   }
}
function plunger1Launch(obj)
{
   plungObstacle.blnEnabled = false;
   setTimeout(restorePlungObstacle,100);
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
   if(obj.vX + obj.vY < 8)
   {
      _loc4_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
      _loc2_ = 0.8 + random(400) * 0.001;
      _loc3_ = 8 / _loc4_;
      obj.vX = obj.vX * _loc3_ * _loc2_;
      obj.vY = obj.vY * _loc3_ * _loc2_;
   }
}
function leftBumperHit(obj)
{
   bumperHit(obj);
}
function rightBumperHit(obj)
{
   bumperHit(obj);
}
function centerBumperHit(obj)
{
   bumperHit(obj);
}
function RTSpinnerHit(obj)
{
   obj.vY += random(Math.ceil(Math.abs(obj.vX))) / Math.ceil(Math.abs(obj.vX)) * 8 - 4;
}
function leftKickerHit(obj)
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(obj.vX + obj.vY < 9)
   {
      _loc4_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
      _loc2_ = 0.8 + random(400) * 0.001;
      _loc3_ = 9 / _loc4_;
      obj.vX = obj.vX * _loc3_ * _loc2_;
      obj.vY = obj.vY * _loc3_ * _loc2_;
   }
}
function rightKickerHit(obj)
{
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(obj.vX + obj.vY < 9)
   {
      _loc4_ = Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY);
      _loc2_ = 0.8 + random(400) * 0.001;
      _loc3_ = 9 / _loc4_;
      obj.vX = obj.vX * _loc3_ * _loc2_;
      obj.vY = obj.vY * _loc3_ * _loc2_;
   }
}
paramXML = new XML("<components proper=\"true\"><BRampAux type=\"Obstacle\"><YReflectance>0.3</YReflectance><XReflectance>1.2</XReflectance><location>bottomRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></BRampAux><BRampCnt type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>0.9</XReflectance><location>bottomRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></BRampCnt><BRampCntLeft type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>0.9</XReflectance><location>bottomRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></BRampCntLeft><BRampCntRight type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>0.9</XReflectance><location>bottomRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></BRampCntRight><LBSpinner type=\"Spinner\"><location>table</location><rotationScore>0</rotationScore><agility>0.5</agility><decaySpeed>1</decaySpeed><animationFrames>8</animationFrames><activateScore>50</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></LBSpinner><LTSpinner type=\"Spinner\"><location>table</location><rotationScore>0</rotationScore><agility>0.5</agility><decaySpeed>1</decaySpeed><animationFrames>8</animationFrames><activateScore>50</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></LTSpinner><RBSpinner type=\"Spinner\"><location>table</location><rotationScore>0</rotationScore><agility>0.5</agility><decaySpeed>1</decaySpeed><animationFrames>8</animationFrames><activateScore>50</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></RBSpinner><RTSpinner type=\"Spinner\"><location>table</location><rotationScore>0</rotationScore><agility>0.5</agility><decaySpeed>1</decaySpeed><animationFrames>8</animationFrames><activateScore>50</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></RTSpinner><TRampLeft1 type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>1.32</XReflectance><location>topRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></TRampLeft1><TRampLeft2 type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>1.2</XReflectance><location>topRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></TRampLeft2><TRampLeft3 type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>0.8</XReflectance><location>topRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></TRampLeft3><TRampRight1 type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>1.5</XReflectance><location>topRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></TRampRight1><TRampRight2 type=\"Obstacle\"><YReflectance>0.2</YReflectance><XReflectance>0.9</XReflectance><location>topRamp</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></TRampRight2><ballEmitter1 type=\"BallEmitter\"><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></ballEmitter1><bendOver type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>2000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></bendOver><centerBumper type=\"Obstacle\"><YReflectance>0.9</YReflectance><XReflectance>1.5</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>1000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></centerBumper><deadArea type=\"RollOver\"><location>everywhere</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></deadArea><enterBRamp type=\"RollOver\"><location>table</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterBRamp><enterTRamp type=\"RollOver\"><location>bottomRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></enterTRamp><garageOver type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></garageOver><holeGate type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></holeGate><leaveBRamp type=\"RollOver\"><location>bottomRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveBRamp><leaveTRamp type=\"RollOver\"><location>topRamp</location><blnOnLeaving>false</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leaveTRamp><leftBlocker type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></leftBlocker><leftBrd1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd1><leftBrd2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd2><leftBrd3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd3><leftBrd4 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBrd4><leftBumper type=\"Obstacle\"><YReflectance>0.9</YReflectance><XReflectance>1.5</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>1000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftBumper><leftFlipper type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.17</deviation><amplitude>27</amplitude><flipperLength>87</flipperLength><blnLeft>true</blnLeft><flipSpeed>17</flipSpeed><pivotRadius>7.4</pivotRadius><outwardCorrection>0.4</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftFlipper><leftGroove type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>true</yDepthMode><alwaysInFront>true</alwaysInFront></leftGroove><leftHole type=\"Hole\"><location>topRamp</location><blnInlet>true</blnInlet><blnOutlet>true</blnOutlet><departureHole>leftHole</departureHole><blnTimeoutRelease>false</blnTimeoutRelease><departureTimeout>2000</departureTimeout><departureSpeed>4</departureSpeed><holeRadius>20</holeRadius><blnUseLaunchVector>true</blnUseLaunchVector><maxSpeed>30</maxSpeed><activateScore>3000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftHole><leftIsland type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftIsland><leftKicker type=\"Obstacle\"><YReflectance>1.8</YReflectance><XReflectance>0.8</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>true</yDepthMode><alwaysInFront>true</alwaysInFront></leftKicker><leftKickerAux type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></leftKickerAux><mid1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid1><mid2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid2><mid3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1.18</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid3><mid4 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid4><mid5 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></mid5><plungObstacle type=\"Obstacle\"><YReflectance>0.4</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></plungObstacle><plunger1 type=\"Plunger\"><maxSpeed>19</maxSpeed><chargeTime>400</chargeTime><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></plunger1><rightBlocker type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></rightBlocker><rightBrd1 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>1.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBrd1><rightBrd2 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>1.08</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBrd2><rightBrd3 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>1.27</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBrd3><rightBumper type=\"Obstacle\"><YReflectance>0.9</YReflectance><XReflectance>1.5</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>1000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightBumper><rightFlipper type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.17</deviation><amplitude>27</amplitude><flipperLength>87</flipperLength><blnLeft>false</blnLeft><flipSpeed>17</flipSpeed><pivotRadius>7.4</pivotRadius><outwardCorrection>0.4</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper><rightFlipper2 type=\"Flipper\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><deviation>0.2</deviation><amplitude>27</amplitude><flipperLength>87</flipperLength><blnLeft>false</blnLeft><flipSpeed>15</flipSpeed><pivotRadius>7.4</pivotRadius><outwardCorrection>-0.2</outwardCorrection><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightFlipper2><rightGroove type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>true</yDepthMode><alwaysInFront>true</alwaysInFront></rightGroove><rightHole type=\"Hole\"><location>table</location><blnInlet>true</blnInlet><blnOutlet>true</blnOutlet><departureHole>rightHole</departureHole><blnTimeoutRelease>false</blnTimeoutRelease><departureTimeout>2000</departureTimeout><departureSpeed>10</departureSpeed><holeRadius>24</holeRadius><blnUseLaunchVector>true</blnUseLaunchVector><maxSpeed>30</maxSpeed><activateScore>3000</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightHole><rightIsland type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>true</yDepthMode><alwaysInFront>true</alwaysInFront></rightIsland><rightKicker type=\"Obstacle\"><YReflectance>1.8</YReflectance><XReflectance>0.8</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>100</activateScore><yDepthMode>true</yDepthMode><alwaysInFront>true</alwaysInFront></rightKicker><rightKickerAux type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></rightKickerAux><saver type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></saver><switchOver1 type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></switchOver1><switchOver2 type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></switchOver2><switchOver3 type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></switchOver3><switchOver4 type=\"RollOver\"><location>table</location><blnOnLeaving>true</blnOnLeaving><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></switchOver4><target1 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>0.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>300</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></target1><target2 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>0.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>300</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></target2><target3 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>0.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>300</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></target3><target4 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>0.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>300</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></target4><target5 type=\"Obstacle\"><YReflectance>0.1</YReflectance><XReflectance>0.1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>300</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>false</alwaysInFront></target5><topBrd type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>0.9</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topBrd><topIsland1 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topIsland1><topIsland2 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topIsland2><topIsland3 type=\"Obstacle\"><YReflectance>0.7</YReflectance><XReflectance>1</XReflectance><location>table</location><ySpeedThreshold>0.7</ySpeedThreshold><activateScore>0</activateScore><yDepthMode>false</yDepthMode><alwaysInFront>true</alwaysInFront></topIsland3></components>");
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
var ballR = 7.5;
var gravity = 0.12;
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
var arrRamps = new Array("bottomRamp","topRamp");
var bottomRampTop = new Array("mcBottomRampTop");
var bottomRampBottom = new Array("mcBottomRampBottom");
var bottomRampDepths = new Array(4050,4060);
var bottomRampBallDepth = 4051;
var topRampTop = new Array();
var topRampBottom = new Array("mcTopRampBottom");
var topRampDepths = new Array(4030,4040);
var topRampBallDepth = 4031;
createSound("sndBumper1",100,false);
createSound("sndBumper2",100,false);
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
var deffaultSound = sndHit;
var ballsLeft = 5;
var ballNumber = 5;
var lastBallX = 64;
var ballInterval = 15;
var missionState = 0;
var holeBalls = 0;
var targetBonusState = 1;
var arrHitTargets = new Array(0,0,0,0,0,0);
var blnFranticLights = false;
var lightText1 = "SPEED";
var lightText2 = "RACER";
var lighTextPos = 0;
var hitTargets = 0;
var posInt = null;
var blnBumperBonus = false;
var switchLights = 0;
var franticSwitchPos = 1;
var arrSwitchLights = new Array(0,0,0,0,0);
