function boardInit()
{
   curRound = 1;
   blnPause = false;
   blnStars = false;
   _parent.gameStart();
   mcLane.swapDepths(40);
   mcHelp.swapDepths(57);
   mcBall.removeMovieClip();
   this.attachMovie("mcBall","mcBall",1100);
   mcBall._x = -2 * ballR;
   leftHoleX = mcLTHoleBack._x;
   mcLTHoleFront._x = mcLTHoleBack._x;
   rightHoleX = rightBoard - (leftHoleX - leftBoard);
   mcRTHoleBack._x = rightHoleX;
   mcRTHoleFront._x = rightHoleX;
   mcMTHoleBack._x = center;
   mcMTHoleFront._x = center;
   mcMHoleBack._x = center;
   mcMHoleFront._x = center;
   mcBHoleBack._x = center;
   mcBHoleFront._x = center;
   topHoleY = (trampY - mcLTHoleBack._y) / Math.cos(beta);
   mcLTHoleFront._y = mcLTHoleBack._y;
   mcRTHoleBack._y = mcLTHoleBack._y;
   mcRTHoleFront._y = mcLTHoleBack._y;
   mcMTHoleBack._y = mcLTHoleBack._y;
   mcMTHoleFront._y = mcLTHoleBack._y;
   midHoleY = (trampY - mcMHoleBack._y) / Math.cos(beta);
   bottomHoleY = (trampY - mcBHoleBack._y) / Math.cos(beta);
   mcMHoleFront._y = mcMHoleBack._y;
   mcBHoleFront._y = mcBHoleBack._y;
   mcArc._x = center;
   mcBackArc._x = center;
   mcFrontArc._x = center;
   mcFrontArc._y = mcBackArc._y;
   circleY = (trampY - mcBackArc._y) / Math.cos(beta);
   mcArc._y = mcCircle._y + 2;
   mcCircleGap._x = center;
   mcBorderGap._x = center;
   borderGapY = (trampY - mcBorderGap._y) / Math.cos(beta);
   circleGapY = (trampY - mcCircleGap._y) / Math.cos(beta);
   Key.addListener(this);
   arrXHoles[0] = leftHoleX;
   arrXHoles[1] = center;
   arrXHoles[2] = rightHoleX;
   arrXHoles[3] = center;
   arrXHoles[4] = center;
   arrYHoles[0] = topHoleY;
   arrYHoles[1] = topHoleY;
   arrYHoles[2] = topHoleY;
   arrYHoles[3] = midHoleY;
   arrYHoles[4] = bottomHoleY;
   arrNameHoles[0] = mcLTHoleFront;
   arrNameHoles[1] = mcMTHoleFront;
   arrNameHoles[2] = mcRTHoleFront;
   arrNameHoles[3] = mcMHoleFront;
   arrNameHoles[4] = mcBHoleFront;
   i = 0;
   while(i < 3)
   {
      arrBackHoleDepths[i] = 100 * i + 100;
      arrFrontHoleDepths[i] = 100 * i + 400;
      i++;
   }
   arrFrontHoleDepths[3] = 900;
   arrBackHoleDepths[3] = 800;
   arrFrontHoleDepths[4] = 1100;
   arrBackHoleDepths[4] = 1000;
   i = 0;
   while(i < 5)
   {
      arrNameHoles[i].swapDepths(arrFrontHoleDepths[i]);
      i++;
   }
   arrNameHoles[0] = mcLTHoleBack;
   arrNameHoles[1] = mcMTHoleBack;
   arrNameHoles[2] = mcRTHoleBack;
   arrNameHoles[3] = mcMHoleBack;
   arrNameHoles[4] = mcBHoleBack;
   i = 0;
   while(i < 5)
   {
      eval(arrNameHoles[i]._name + "t").swapDepths(arrBackHoleDepths[i] + 2);
      eval(arrNameHoles[i]._name + "t")._x = arrNameHoles[i]._x;
      eval(arrNameHoles[i]._name + "t")._y = arrNameHoles[i]._y - 18;
      i++;
   }
   mcBHoleBack2._x = center;
   mcBHoleBack2._y = mcBHole._y + 19;
   mcBHoleBack2.swapDepths(1102);
   i = 0;
   while(i < 5)
   {
      arrNameHoles[i].swapDepths(arrBackHoleDepths[i]);
      i++;
   }
   mcFrontArc.swapDepths(1200);
   mcBackArc.swapDepths(700);
   mcArc.swapDepths(1300);
   mcCircleGap.swapDepths(1101);
   mcBorderGap.swapDepths(1201);
   scores = 0;
   ballCnt = 0;
   this.attachMovie("mcScoresMask","mcScoresMask",this.getNextHighestDepth(),{_x:140,_y:102});
   mcScores.setMask(mcScoresMask);
   snd1.attachSound("BELLTREE");
   snd1.setVolume(20);
   snd1.start(0,1);
}
function sqr(qq)
{
   return qq * qq;
}
function roundInit()
{
   ballCnt++;
   mcBall.mcBikeShadow._visible = true;
   mcHoleMask.removeMovieClip();
   if(ballCnt == arrRoundBalls[curRound] + 1)
   {
      mcScores.txtScores.text = scores;
      if(curRound >= 3)
      {
         mcBall.removeMovieClip();
         strState = "wait";
         trace("");
         trace("gameOver");
         removeMovieClip("mcBallStar" + (ballCnt - 1));
         _parent.setScore(scores);
         _parent.gameOver();
         return undefined;
      }
      curRound++;
      ballCnt = 1;
      blnStars = false;
   }
   if(ballCnt == 1 && !blnStars)
   {
      blnStars = true;
      i = 1;
      while(i <= arrRoundBalls[curRound])
      {
         var ft = arrRoundBalls[curRound];
         this.attachMovie("mcBallStar" + curRound,"mcBallStar" + i,i);
         eval("mcBallStar" + i)._x = 667 - (arrRoundBalls[curRound] - 1) / 2 * starInterval + starInterval * (i - 1);
         eval("mcBallStar" + i)._y = 103;
         eval("mcBallStar" + i)._xscale = 80;
         eval("mcBallStar" + i)._yscale = 80;
         i++;
      }
      blnPause = true;
      this.attachMovie("mcRound" + curRound,"mcRound",this.getNextHighestDepth());
      mcRound._x = center;
      mcRound._y = 370;
      mcRound.seenFrames = 0;
      mcRound._visible = false;
      mcBall._visible = false;
      mcRound.onEnterFrame = function()
      {
         if(this.seenFrames == 20)
         {
            mcRound._visible = true;
            snd2.attachSound("10_points");
            snd2.setVolume(100);
            snd2.start(0,1);
         }
         if(this.seenFrames > 70)
         {
            mcBall._visible = true;
            auxInit();
            blnPause = false;
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
         else
         {
            this.seenFrames++;
         }
      };
   }
   else
   {
      auxInit();
   }
}
function auxInit()
{
   mcBall._xscale = 100;
   mcBall._yscale = 100;
   mcBall.swapDepths(2000);
   mcBall._alpha = 100;
   mcBall._x = leftBorder + (rightBorder - leftBorder) / 2;
   mcBall._y = gameHeight - 55;
   mcScores.txtScores.text = scores;
   strState = "ballPos";
   removeMovieClip("mcBallStar" + (ballCnt - 1));
   blnOut = false;
   blnAllowThr = false;
   blnCircles = false;
   blnToHole = false;
   borderCollision = 0;
   boardCollision = 0;
   blnRoll = false;
   numCalc = 0;
   blnRolled = false;
   toHoleState = 0;
   viewHeightDist = 130;
   circleRad = 66;
   delete arrXCoords;
   arrXCoords = new Array();
   delete arrYCoords;
   arrYCoords = new Array();
   mcBall.mcBallAnim.gotoAndStop(1);
}
stop();
var gameWidth = 800;
var gameHeight = 600;
var scores = 0;
var ballCnt = 0;
var blnPause = false;
var PI = 3.141592653589793;
var leftBorder = 110;
var rightBorder = 680;
var center = (rightBorder + leftBorder) / 2;
var trampY = 320;
var borderTop = 320;
var leftBoard = 276;
var rightBoard = rightBorder - (leftBoard - leftBorder);
var borderAngle = Math.atan((gameHeight - trampY) / (leftBoard - leftBorder));
var borderProect = borderAngle / (PI - borderAngle);
var bATang = Math.tan(borderAngle);
var reflectRatio = 0.8;
var boardShift = 8;
var borderTopLeft = 244;
var borderTopRight = rightBoard + (leftBoard - borderTopLeft);
var leftGutter = 295;
var rightGutter = 494;
var holeRad = 5;
var holeRadExt = 22;
var holeRadExt2 = sqr(holeRadExt);
var holeHeight = 16;
var leftHoleX = 230;
var rightHoleX;
var topHoleY = 120;
var midHoleY = 140;
var bottomHoleY = 160;
var circleY = 160;
var circleRad = 66;
var circleRad_2 = sqr(circleRad);
var arcRad = 102;
var arcRad_2 = sqr(arcRad);
var borderGapY;
var circleGapY;
var arrXHoles = new Array();
var arrYHoles = new Array();
var arrNameHoles = new Array();
var arrBackHoleDepths = new Array();
var arrFrontHoleDepths = new Array();
var viewHeight = 250;
var viewHeight_2 = sqr(250);
var viewHeightDist = 130;
var ballR = 13;
var ballR_2 = sqr(ballR);
var ballDepth = 2000;
var moveAngle = PI / 2;
var viewDistStart = Math.sqrt(viewHeight * viewHeight + viewHeightDist * viewHeightDist);
var viewDist = viewDistStart;
var dY;
var dY1;
var dX;
var dX1;
var numCalc = 0;
var viewCos;
var distRatio;
var minDistRatio = 0.28;
var lastCursorPosX = null;
var lastCursorPosY = null;
var curVelX;
var curVelY;
var speedRatio = 17;
var minVel = -34;
var maxVel = -109;
var x1;
var y1;
var z1;
var vX;
var vY;
var vZ;
var beta = PI / 4;
var mg = 0.57;
var alpha = PI / 5;
var sinAlpha = Math.sin(alpha);
var sinBeta = Math.sin(beta);
var tanBeta = Math.tan(beta);
var dRend = Math.sin(beta) * ballR - 1;
var circleH;
var h;
var hX;
var hY;
var hObj;
var holeVel = 0.3;
var holeAccel = 1;
var blnToHole = false;
var dPreDepth = Math.tan(beta) * holeHeight + Math.tan((PI / 2 - beta) / 2) * ballR;
var strState = "wait";
var blnAllowThr = false;
var blnOut = false;
var blnRoll = false;
var blnCircles = false;
var borderCollision = 0;
var maxAngle = 0.6;
var blnRolled = false;
var toHoleState = 0;
var arrXCoords = new Array();
var arrYCoords = new Array();
var textF = new TextFormat();
var globalSound = new Sound(this);
var snd1 = new Sound(mcBG);
var snd2 = new Sound(mcLane);
var blnStars = false;
var leftStars = 617;
var starInterval = 15;
var curRound = 1;
var arrRoundBalls = new Array(0,5,7,10);
this.onEnterFrame = function()
{
   if(!blnPause)
   {
      switch(strState)
      {
         case "wait":
            wait();
            break;
         case "ballPos":
            ballPos();
            break;
         case "throw":
            throwB();
            break;
         case "roll":
            roll();
            break;
         case "air":
            air();
            break;
         case "board":
            board();
            break;
         case "bottomCircle":
            bottomCircle();
            break;
         case "topCircle":
            topCircle();
            break;
         case "toHole":
            toHole();
         default:
            return;
      }
   }
};
btnCtrl.onPress = function()
{
   if(strState == "ballPos" && !blnPause)
   {
      txtTop.text = "";
      strState = "throw";
      arrXCoords[0] = this._parent._xmouse;
      arrYCoords[0] = this._parent._ymouse;
      mcBall.gotoAndPlay(2);
   }
};
btnCtrl.onRelease = function()
{
   var _loc2_;
   var _loc3_;
   if(strState == "throw" && !blnPause)
   {
      i = 0;
      while(i < 5)
      {
         if(arrYCoords[i] <= 0)
         {
            break;
         }
         i++;
      }
      curVelX = this._parent._xmouse - arrXCoords[i - 1];
      curVelY = this._parent._ymouse - arrYCoords[i - 1];
      _loc3_ = (- minVel) * 0.8 + Math.sqrt(Math.sqrt(Math.sqrt(curVelX * curVelX + curVelY * curVelY))) * speedRatio;
      _loc2_ = Math.atan(curVelX / curVelY) / 3;
      if(isNaN(_loc2_))
      {
         _loc2_ = 0;
      }
      if(curVelY >= 0)
      {
         _loc2_ = (- curVelX) / Math.abs(curVelX) * (maxAngle + 0.2);
         curVelY = 0;
      }
      dX = (- Math.sin(_loc2_)) * _loc3_;
      dY = (- Math.cos(_loc2_)) * _loc3_;
      if(isNaN(dX))
      {
         dX = 0;
      }
      if(isNaN(dY))
      {
         dY = 0;
      }
      if(dY > minVel)
      {
         if(dY != 0)
         {
            dX *= Math.abs(minVel / dY);
         }
         dY = minVel;
      }
      if(dY < maxVel)
      {
         if(dY != 0)
         {
            dX *= Math.abs(maxVel / dY);
         }
         dY = maxVel;
      }
      strState = "roll";
      if(Math.round(ballCnt / 3) == ballCnt / 3)
      {
         txtTop.text = 9 - ballCnt + " balls left";
      }
      if(ballCnt == 9)
      {
         txtTop.text = "";
      }
      txtTop.setTextFormat(textF);
      blnAllowThr = true;
      blnRoll = false;
   }
};
btnCtrl.onReleaseOutside = btnCtrl.onRelease;
btnNewGame.onPress = function()
{
   boardInit();
   roundInit();
};
btnQuitSubmit.onPress = function()
{
   strState = "wait";
};
boardInit();
roundInit();
