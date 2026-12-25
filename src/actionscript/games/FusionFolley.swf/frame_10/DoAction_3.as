function Vector2d(ax, ay)
{
   this.x = ax;
   this.y = ay;
}
function Add(v1, v2)
{
   return new Vector2d(v1.x + v2.x, v1.y + v2.y);
}
function Sub(v1, v2)
{
   return new Vector2d(v1.x - v2.x, v1.y - v2.y);
}
function Nrm(v)
{
   var _loc1_ = v;
   return Math.sqrt(_loc1_.x * _loc1_.x + _loc1_.y * _loc1_.y);
}
function Normz(v)
{
   var _loc1_ = v;
   return new Vector2d(_loc1_.x / Nrm(_loc1_), _loc1_.y / Nrm(_loc1_));
}
function Mul(num, v)
{
   return new Vector2d(num * v.x, num * v.y);
}
function Scal(v1, v2)
{
   return v1.x * v2.x + v1.y * v2.y;
}
function RtoD(x)
{
   return x * 180 / 3.141592653589793;
}
function DtoR(x)
{
   return x * 3.141592653589793 / 180;
}
function gamePause(flag)
{
   if(flag == true)
   {
      pressStop();
   }
   else
   {
      pressStop();
      _global.myVolleyBall.blnGameOn = true;
   }
}
function initialize()
{
   var _loc1_ = _global;
   _loc1_.myVolleyBall.mcOptions._visible = false;
   _loc1_.myVolleyBall.mcLeaveGame._visible = false;
   _loc1_.myVolleyBall.mcGameOver._visible = false;
   faul_f = "";
   pnts1 = pnts2 = 0;
   sets1 = sets2 = 0;
   blnStop = blnBallLost = false;
   newTrajectory = false;
   blnFirstHit = false;
   p1.serving = true;
   p2.serving = false;
   displayScore();
}
function playerBound(v)
{
   var _loc1_ = this;
   var _loc2_ = new Vector2d(v.x, v.y);
   if(_loc1_.speed.y >= 0 && _loc2_.y > yFloor - pengHeight + Rh - 10)
   {
      _loc1_.speed.y = 0;
      _loc2_.y = yFloor - pengHeight + Rh - 10;
      _loc1_.state = true;
   }
   if(_loc1_.speed.x <= 0 && _loc2_.x <= _loc1_.leftBound + Rh)
   {
      _loc1_.speed.x = 0;
      _loc2_.x = _loc1_.leftBound + Rh;
   }
   else if(_loc1_.speed.x >= 0 && _loc2_.x >= _loc1_.rightBound - Rh)
   {
      _loc1_.speed.x = 0;
      _loc2_.x = _loc1_.rightBound - Rh;
   }
   return _loc2_;
}
function ballBound(v)
{
   var _loc2_ = this;
   var _loc1_ = new Vector2d(v.x, v.y);
   var _loc3_ = false;
   if(_loc2_.speed.x < 0 && _loc1_.x <= Rb)
   {
      _loc2_.speed.x *= -1;
      ball_hits_wall.start();
      _loc1_.x = Rb;
      _loc3_ = true;
   }
   else if(_loc2_.speed.x > 0 && _loc1_.x >= closeEdge - Rb)
   {
      _loc2_.speed.x *= -1;
      ball_hits_wall.start();
      _loc1_.x = closeEdge - 2 - Rb;
      _loc3_ = true;
   }
   else if(_loc2_.speed.y < 0 && _loc1_.y <= Rb)
   {
      _loc2_.speed.y *= -1;
      ball_hits_wall.start();
      _loc1_.y = Rb;
      _loc3_ = true;
   }
   else if(_loc2_.speed.x > 0 && _loc2_.crd.x <= 411 - Rb && _loc1_.x > 411 - Rb && _loc1_.y > netTop.y)
   {
      _loc2_.speed.x *= -1;
      ball_hits_net.start();
      _loc1_.x = 410 - Rb;
      _loc3_ = true;
   }
   else if(_loc2_.speed.x < 0 && _loc2_.crd.x >= 415 + Rb && _loc1_.x < 420 + Rb && _loc1_.y > netTop.y)
   {
      _loc2_.speed.x = Math.abs(_loc2_.speed.x);
      ball_hits_net.start();
      _loc1_.x = 420 + Rb;
      _loc3_ = true;
   }
   else if(_loc2_.speed.y > 0 && _loc1_.y > yFloor - Rb)
   {
      _loc1_.y = yFloor - Rb;
      _loc3_ = true;
      if(!blnBallLost)
      {
         hitSound.setPan(50 * (_loc2_.crd.x - netTop.x) / netTop.x);
         ball_hits_ground.start();
         if(_loc1_.x < netTop.x)
         {
            faul("p1");
         }
         else
         {
            faul("p2");
         }
      }
      else
      {
         _loc2_.speed.y *= -0.5;
      }
   }
   if(_loc1_.x <= netTop.x + Rb + 14 && _loc1_.x >= netTop.x - Rb - 14 && _loc1_.y >= netTop.y - Rb - 14 && _loc1_.y < netTop.y)
   {
      var v1 = Sub(_loc1_, netTop);
      var v1_n = Normz(v1);
      var spd_n = Normz(_loc2_.speed);
      if(Nrm(v1) <= Rb + 14 && (Scal(spd_n, v1_n) < 0 || Nrm(_loc2_.speed) == 0))
      {
         _loc2_.speed = Mul(Nrm(_loc2_.speed), Sub(spd_n, Mul(2 * Scal(spd_n, v1_n), v1_n)));
         _loc3_ = true;
         ball_hits_net.start();
      }
   }
   if(_loc3_)
   {
      _loc2_.speed = Mul(kElasti, _loc2_.speed);
      newTrajectory = true;
   }
   return _loc1_;
}
function faul(a)
{
   var _loc1_ = _global;
   var _loc2_ = a;
   if(_loc2_ == "p1")
   {
      point_made.start(0, 1);
      pnts2++;
      if(pBVV == 2)
      {
         totalPoints -= 20 * (4 - _loc1_.myVolleyBall.userLevel);
         if(totalPoints < 0)
         {
            totalPoints = 0;
         }
         oohSound.start(0, 1);
         p1.serving = false;
         p2.serving = true;
      }
      else
      {
         point_made.start();
         totalPoints += 100 * (4 - _loc1_.myVolleyBall.userLevel);
         rejoicing();
         p1.serving = true;
         p2.serving = false;
      }
      checkPoints();
   }
   else if(_loc2_ == "p2")
   {
      point_made.start(0, 1);
      pnts1++;
      if(pBVV == 1)
      {
         totalPoints -= 20 * (4 - _loc1_.myVolleyBall.userLevel);
         if(totalPoints < 0)
         {
            totalPoints = 0;
         }
         oohSound.start(0, 1);
         p1.serving = false;
         p2.serving = true;
      }
      else
      {
         totalPoints += 100 * (4 - _loc1_.myVolleyBall.userLevel);
         rejoicing();
         p1.serving = true;
         p2.serving = false;
      }
      checkPoints();
   }
   faul_f = _loc2_;
   blnBallLost = true;
}
function restart()
{
   eval("player" + pBVV).gotoAndStop(2);
   eval("player" + pYou).gotoAndStop(1);
   if(!p1.auto)
   {
      strPlayer = "p1";
   }
   else if(!p2.auto)
   {
      strPlayer = "p2";
   }
   else
   {
      strPlayer = "";
   }
   p1.touch = p2.touch = 0;
   p1.state = p2.state = false;
   p1.move(startP1);
   p2.move(startP2);
   p1.syn();
   p2.syn();
   if(p1.serving)
   {
      b1.speed = new Vector2d(0, -100);
      b1.moveState = true;
      b1.move(startBall1);
   }
   else if(p2.serving)
   {
      b1.speed = new Vector2d(0, 0);
      b1.moveState = false;
      b1.move(startBall2);
   }
   b1.syn();
   faul_f = "";
   blnBallLost = false;
   blnFirstHit = true;
   timeWaiting = 0;
   whistle.start(0, 1);
}
function autoGo(dt, pl)
{
   if(blnBallLost)
   {
      pl.mStop();
      return;
   }
   if(pl.serving && !b1.moveState)
   {
      pl.mStop();
      pl.mJump();
      return;
   }
   if(newTrajectory)
   {
      controlPoint = new Vector2D(0, 0);
      controlPoint = calcTrajectory(dt);
      newPos = controlPoint.x;
      newPos += random(40) - 20;
      newTrajectory = false;
   }
   if(newPos < pl.rightBound + Rh && newPos > pl.leftBound - Rh)
   {
      if(pl.state && pl.crd.x != newPos)
      {
         var dx = dt * (pengSpeed + pengSpeed * Math.abs(pl.crd.x - newPos) / (pl.rightBound - pl.leftBound));
         if(Math.abs(pl.crd.x - newPos) <= dx)
         {
            pl.crd.x = newPos;
         }
         else if(pl.crd.x < newPos)
         {
            pl.crd.x += dx;
         }
         else
         {
            pl.crd.x -= dx;
         }
         eval(pl.name).body.play();
      }
   }
   if(Nrm(Sub(pl.crd, b1.crd)) < Rh + 2 * Rb)
   {
      if(pl.crd.x > b1.crd.x + Rb && b1.speed.y > 0 && pl.crd.y > b1.crd.y + Rb && Nrm(b1.speed) < 300)
      {
         pl.mJump();
      }
   }
}
function calcTrajectory(tic)
{
   var _loc3_ = this;
   fullLength = 780;
   nearNet = 411;
   farNet = 428;
   var _loc1_ = new Vector2D(b1.crd.x, b1.crd.y);
   var _loc2_ = new Vector2D(b1.speed.x, b1.speed.y);
   testExampleVar = 0;
   while(_loc1_.y < yFloor - pengHeight && testExampleVar < 200)
   {
      testExampleVar++;
      _loc2_ = Add(_loc2_, Mul(3 * tic, accel2));
      _loc1_ = Add(_loc1_, Mul(3 * tic, _loc2_));
      if(_loc2_.x < 0 && _loc1_.x <= Rb)
      {
         _loc1_.x = Rb;
         break;
      }
      else if(_loc2_.x > 0 && _loc1_.x >= fullLength - Rb)
      {
         _loc1_.x = fullLength - Rb;
         break;
      }
      else if(_loc2_.y < 0 && _loc1_.y <= Rb)
      {
         _loc1_.y = Rb;
         break;
      }
      else if(_loc2_.x > 0 && _loc1_.x >= nearNet - Rb && _loc1_.x < farNet && _loc1_.y > netTop.y)
      {
         _loc1_.x = nearNet - Rb;
         break;
      }
      else if(_loc2_.x < 0 && _loc1_.x > nearNet && _loc1_.x <= farNet + Rb && _loc1_.y > netTop.y)
      {
         _loc1_.x = farNet + Rb;
         break;
      }
      else if(_loc2_.y > 0 && _loc1_.y > yFloor - pengHeight)
      {
         _loc1_.y = yFloor - pengHeight;
         ballAngle = Math.atan2(_loc2_.y, _loc2_.x);
         netAngle = Math.atan2(_loc1_.y - (netTop.y - Rb), _loc1_.x - netTop.x);
         _loc1_.x += Rh * Math.sin(ballAngle - netAngle) * 2 / 3;
         break;
      }
      else if(_loc1_.x <= netTop.x + Rb + 14 && _loc1_.x >= netTop.x - Rb - 14 && _loc1_.y >= netTop.y - Rb - 14 && _loc1_.y < netTop.y)
      {
         if(Nrm(v1) <= Rb + 14 && (Scal(spd_n, v1_n) < 0 || Nrm(_loc3_.speed) == 0))
         {
            var v1 = Sub(_loc1_, netTop);
            var v1_n = Normz(v1);
            var spd_n = Normz(_loc2_);
            if(Nrm(v1) <= Rb + 14 && (Scal(spd_n, v1_n) < 0 || Nrm(_loc2_) == 0))
            {
               _loc3_.speed = Mul(Nrm(_loc2_), Sub(spd_n, Mul(2 * Scal(spd_n, v1_n), v1_n)));
               break;
            }
         }
      }
   }
   return _loc1_;
}
function mainLoop()
{
   if(!blnStop)
   {
      if(blnMouseControl)
      {
         myMouseMove();
      }
      else
      {
         myPressKeys();
      }
      dt = default_tiker.tik();
      p1.winking(dt);
      p2.winking(dt);
      if(blnBallLost)
      {
         timeWaiting += dt;
         if(timeWaiting > timePause)
         {
            restart();
         }
      }
      while(dt > tQ)
      {
         p1.think(tQ);
         p2.think(tQ);
         p1.syn();
         p2.syn();
         b1.think(tQ);
         b1.syn();
         dt -= tQ;
      }
      p1.think(dt);
      p2.think(dt);
      p1.syn();
      p2.syn();
      b1.think(dt);
      b1.syn();
      b1.rotate();
   }
   else
   {
      dt = default_tiker.tik();
   }
}
function myPressKeys()
{
   if(Key.isDown(37))
   {
      eval(strPlayer).mLeft();
   }
   else if(Key.isDown(39))
   {
      eval(strPlayer).mRight();
   }
   else
   {
      eval(strPlayer).speed.x = 0;
   }
   if(Key.isDown(32))
   {
      eval(strPlayer).mJump();
   }
}
function myMouseMove()
{
   if(_ymouse > 0 && _ymouse < 600 && eval(strPlayer).state && !blnStop)
   {
      var xPosition = eval(eval(strPlayer).name)._x;
      if(_xmouse - xPosition > 10)
      {
         eval(strPlayer).mRight();
         eval(strPlayer).speed.x += pengSpeed * (_xmouse - xPosition) / netTop.x;
         return;
      }
      else if(xPosition - _xmouse > 10)
      {
         eval(strPlayer).mLeft();
         eval(strPlayer).speed.x += pengSpeed * (_xmouse - xPosition) / netTop.x;
         return;
      }
      else
      {
         eval(strPlayer).speed.x = 0;
      }
   }
}
function myMouseUp()
{
   if(_ymouse > 0 && _ymouse < 600 && eval(strPlayer).state && !blnStop && blnMouseControl)
   {
      eval(strPlayer).mJump();
   }
}
function pressStop()
{
   blnStop = !blnStop;
   if(blnStop)
   {
      _global.myVolleyBall.mcStop.gotoAndStop("lblPlay");
   }
   else
   {
      _global.myVolleyBall.mcStop.gotoAndStop("lblStop");
   }
}
function checkPoints()
{
   var _loc2_ = undefined;
   var _loc1_ = undefined;
   if(gameMode == 1)
   {
      _loc2_ = 7;
      _loc1_ = 1;
   }
   else if(gameMode == 2)
   {
      _loc2_ = 7;
      _loc1_ = 3;
   }
   else if(gameMode == 3)
   {
      _loc2_ = 7;
      _loc1_ = 5;
   }
   if(pnts1 >= _loc2_)
   {
      pnts1 = pnts2 = 0;
      sets1++;
      if(sets1 == _loc1_ || sets1 - sets2 >= Math.ceil(_loc1_ / 2))
      {
         if(pBVV == 1)
         {
            evilSky.play();
         }
         else
         {
            gameOver(p1);
         }
      }
      else
      {
         whistle.start(0, 3);
         changePositions();
      }
   }
   if(pnts2 >= _loc2_)
   {
      pnts1 = pnts2 = 0;
      sets2++;
      if(sets2 == _loc1_ || sets2 - sets1 >= Math.ceil(_loc1_ / 2))
      {
         if(pBVV == 2)
         {
            evilSky.play();
         }
         else
         {
            gameOver(p2);
         }
      }
      else
      {
         changePositions();
      }
   }
   displayScore();
}
function changePositions()
{
   var sets;
   p1.auto = !p1.auto;
   p2.auto = !p2.auto;
   p1.serving = !p1.serving;
   p2.serving = !p2.serving;
   sets = sets1;
   sets1 = sets2;
   sets2 = sets;
   sets = pBVV;
   pBVV = pYou;
   pYou = sets;
   eval("player" + pBVV).gotoAndStop(2);
   eval("player" + pYou).gotoAndStop(1);
}
function headsCrd()
{
   p1.getHeadCrd();
   p2.getHeadCrd();
}
function setOptions()
{
   var _loc1_ = _global;
   _loc1_.myVolleyBall.mcOptions.faderSpeed.knob._x = pengSpeed - 100;
   _loc1_.myVolleyBall.mcOptions.faderJump.knob._x = Math.abs(jSpeed.y) * 2 - 300;
   _loc1_.myVolleyBall.mcOptions.faderSound.knob._x = globalSound.getVolume() * 2;
}
function getOptions()
{
   var _loc1_ = _global;
   pengSpeed = _loc1_.myVolleyBall.mcOptions.faderSpeed.knob._x + 100;
   jSpeed.y = -0.5 * (_loc1_.myVolleyBall.mcOptions.faderJump.knob._x + 300);
   globalSound.setVolume(Math.round(_loc1_.myVolleyBall.mcOptions.faderSound.knob._x * 0.5));
}
function pressOptions()
{
   var _loc1_ = _global;
   _loc1_.myVolleyBall.pressStop();
   _loc1_.myVolleyBall.pressRadioButton("");
   _loc1_.myVolleyBall.setOptions();
   _loc1_.myVolleyBall.mcOptions._visible = true;
}
function pressLeaveGame()
{
   _global.myVolleyBall.pressStop();
   _global.myVolleyBall.mcLeaveGame._visible = true;
}
function gameOver(pl)
{
   var _loc1_ = _global;
   if(!pl.auto)
   {
      _loc1_.myVolleyBall.strGameOver = "You win!!!";
   }
   else
   {
      _loc1_.myVolleyBall.strGameOver = "You lost!";
   }
   pauseGame(true);
   _parent.setScore(totalPoints);
   _parent.gameOver(totalPoints);
   _loc1_.myVolleyBall.mcGameOver._visible = true;
}
function pressRadioButton(rbName)
{
   var _loc1_ = _global;
   var _loc2_ = rbName;
   if(_loc2_ == "mcMode1")
   {
      _loc1_.myVolleyBall.gameMode = 1;
      _loc1_.myVolleyBall.mcOptions.mcMode2.gotoAndStop("lblNoCheck");
      _loc1_.myVolleyBall.mcOptions.mcMode3.gotoAndStop("lblNoCheck");
   }
   else if(_loc2_ == "mcMode2")
   {
      _loc1_.myVolleyBall.gameMode = 2;
      _loc1_.myVolleyBall.mcOptions.mcMode1.gotoAndStop("lblNoCheck");
      _loc1_.myVolleyBall.mcOptions.mcMode3.gotoAndStop("lblNoCheck");
   }
   else if(_loc2_ == "mcMode3")
   {
      _loc1_.myVolleyBall.gameMode = 3;
      _loc1_.myVolleyBall.mcOptions.mcMode1.gotoAndStop("lblNoCheck");
      _loc1_.myVolleyBall.mcOptions.mcMode2.gotoAndStop("lblNoCheck");
   }
   else if(_loc2_ == "mcMouseCtrl")
   {
      _loc1_.myVolleyBall.blnMouseControl = true;
      _loc1_.myVolleyBall.mcOptions.mcKeyboardCtrl.gotoAndStop("lblNoCheck");
   }
   else if(_loc2_ == "mcKeyboardCtrl")
   {
      _loc1_.myVolleyBall.blnMouseControl = false;
      _loc1_.myVolleyBall.mcOptions.mcMouseCtrl.gotoAndStop("lblNoCheck");
   }
   if(_loc1_.myVolleyBall.gameMode == 1)
   {
      _loc1_.myVolleyBall.mcOptions.mcMode1.gotoAndStop("lblCheck");
   }
   else if(_loc1_.myVolleyBall.gameMode == 2)
   {
      _loc1_.myVolleyBall.mcOptions.mcMode2.gotoAndStop("lblCheck");
   }
   else if(_loc1_.myVolleyBall.gameMode == 3)
   {
      _loc1_.myVolleyBall.mcOptions.mcMode3.gotoAndStop("lblCheck");
   }
   if(blnMouseControl)
   {
      _loc1_.myVolleyBall.mcOptions.mcMouseCtrl.gotoAndStop("lblCheck");
   }
   else
   {
      _loc1_.myVolleyBall.mcOptions.mcKeyboardCtrl.gotoAndStop("lblCheck");
   }
}
function rejoicing()
{
   var _loc1_ = _global;
   applauseSound.start(0, 1);
   _loc1_.myVolleyBall.mcChuk1.gotoAndPlay(Math.floor(Math.random() * 55));
   _loc1_.myVolleyBall.mcChuk2.gotoAndPlay(Math.floor(Math.random() * 40));
   _loc1_.myVolleyBall.mcChuk3.gotoAndPlay(Math.floor(Math.random() * 40));
   _loc1_.myVolleyBall.mcChuk4.gotoAndPlay(Math.floor(Math.random() * 55));
   _loc1_.myVolleyBall.mcChuk5.gotoAndPlay(Math.floor(Math.random() * 55));
   _loc1_.myVolleyBall.mcChuk6.gotoAndPlay(Math.floor(Math.random() * 40));
}
function displayScore()
{
   var _loc1_ = _global;
   _loc1_.myVolleyBall.mcPoints21.gotoAndStop(Math.floor(pnts2 / 10) + 1);
   _loc1_.myVolleyBall.mcPoints22.gotoAndStop(pnts2 % 10 + 1);
   _loc1_.myVolleyBall.mcPoints11.gotoAndStop(Math.floor(pnts1 / 10) + 1);
   _loc1_.myVolleyBall.mcPoints12.gotoAndStop(pnts1 % 10 + 1);
   _loc1_.myVolleyBall.mcSet1.gotoAndStop(sets1 + 1);
   _loc1_.myVolleyBall.mcSet2.gotoAndStop(sets2 + 1);
   strP1 = !p1.auto ? "Player" : "Baron Von Viktor";
   strP2 = !p2.auto ? "Player" : "Baron Von Viktor";
}
stop();
clock = function()
{
   this.prevTime = new Date();
};
clock.prototype.tik = function()
{
   var _loc3_ = new Date();
   var _loc1_ = this.prevTime.getTime();
   var _loc2_ = _loc3_.getTime();
   this.prevTime = new Date();
   return (_loc2_ - _loc1_) / 1000;
};
default_tiker = new clock();
var gameLevel = 1;
var blnSound = true;
var Rh = 34;
var Rb = 23;
var tQ = 0.4;
var pengSpeed = 200;
var kElasti = 0.95;
var jSpeed = new Vector2d(0, -200);
var accel = new Vector2d(0, 400);
var accel2 = new Vector2d(0, 200);
var yFloor = 550;
var xFloor = 800;
var closeEdge = 795;
var pengHeight = _global.myVolleyBall.player1._height;
var netTop = new Vector2d(xFloor / 2, 325);
var startBall1 = new Vector2d(xFloor / 2 - 170.3 + Rb, yFloor - pengHeight - 1.5 * Rb - 100);
var startBall2 = new Vector2d(xFloor / 2 + 170.3 - Rb, yFloor - pengHeight - 1.5 * Rb);
var startP1 = new Vector2d(xFloor / 2 - 196.8 + Rh, yFloor - pengHeight + Rh);
var startP2 = new Vector2d(xFloor / 2 + 196.8 - Rh, yFloor - pengHeight + Rh);
var headPoint = new Object();
var timePause = 2;
var timeWaiting = 0;
var newPos;
var strPlayer = strGameOver = "";
var strP1 = strP2 = "";
var faul_f;
var pnts1;
var pnts2;
var sets1;
var sets2;
var blnStop;
var blnBallLost;
var newTrajectory;
var blnFirstHit;
totalPoints = 0;
player = function(a_name, a_crd, a_left, a_right, bound_func, a_shadow, a_auto)
{
   var _loc1_ = this;
   _loc1_.name = a_name;
   _loc1_.crd = new Vector2d(a_crd.x, a_crd.y);
   _loc1_.state = new Boolean();
   _loc1_.speed = new Vector2d(0, 0);
   _loc1_.bounding = bound_func;
   _loc1_.auto = a_auto;
   _loc1_.serving = false;
   _loc1_.touch = 0;
   _loc1_.timeWinking = 0;
   _loc1_.headCrd = new Vector2d(0, 0);
   _loc1_.pengShadow = a_shadow;
   _loc1_.leftBound = a_left;
   _loc1_.rightBound = a_right;
   _loc1_.state = true;
};
player.prototype.move = function(v)
{
   this.crd.x = v.x;
   this.crd.y = v.y;
};
player.prototype.getHeadCrd = function()
{
   headPoint.x = 0;
   headPoint.y = 0;
   eval(this.name).body.head.localToGlobal(headPoint);
   this.headCrd.x = headPoint.x;
   this.headCrd.y = headPoint.y;
};
player.prototype.syn = function()
{
   eval(this.name)._x = this.crd.x;
   eval(this.name)._y = this.crd.y;
   this.pengShadow._x = this.crd.x - 15;
   this.pengShadow._y = this.crd.y + 115;
   this.pengShadow._xscale = this.pengShadow._yscale = 100 * this.crd.y / pengHeight / 2.5;
   this.getHeadCrd();
};
player.prototype.think = function(dt)
{
   var _loc1_ = this;
   var _loc3_ = dt;
   if(_loc1_.auto)
   {
      autoGo(_loc3_, _loc1_);
   }
   if(!_loc1_.state)
   {
      _loc1_.speed = Add(_loc1_.speed, Mul(_loc3_, accel));
   }
   var _loc2_ = Mul(_loc3_, _loc1_.speed);
   var newCrd = Add(_loc1_.crd, _loc2_);
   _loc1_.move(_loc1_.bounding(newCrd));
};
player.prototype.mLeft = function()
{
   if(!this.state)
   {
      return;
   }
   this.speed = new Vector2d(-pengSpeed, 0);
   eval(this.name).body.play();
};
player.prototype.mRight = function()
{
   if(!this.state)
   {
      return;
   }
   this.speed = new Vector2d(pengSpeed, 0);
   eval(this.name).body.play();
};
player.prototype.mStop = function()
{
   if(!this.state)
   {
      return;
   }
   this.speed = new Vector2d(0, 0);
   eval(this.name).body.gotoAndStop(1);
};
player.prototype.mJump = function()
{
   if(!this.state)
   {
      return;
   }
   this.state = false;
   this.speed = Add(this.speed, jSpeed);
   eval(this.name).body.gotoAndPlay("Jump");
   jump.start();
};
player.prototype.winking = function(dt)
{
   var timeWinking;
   if(eval(this.name).body.head._currentframe > 1)
   {
      if(this.timeWinking < 0.1)
      {
         this.timeWinking += dt;
      }
      else
      {
         eval(this.name).body.head.gotoAndStop("lblOpenEyes");
      }
   }
   else if(Math.floor(Math.random() * 40) == 7)
   {
      this.timeWinking = 0;
      eval(this.name).body.head.gotoAndStop("lblCloseEyes");
   }
};
ball = function(a_name, a_crd, bound_func, a_shadow)
{
   var _loc1_ = this;
   _loc1_.name = a_name;
   _loc1_.crd = new Vector2d(a_crd.x, a_crd.y);
   _loc1_.speed = new Vector2d(0, 0);
   _loc1_.bounding = bound_func;
   _loc1_.moveState = false;
   _loc1_.ballShadow = a_shadow;
};
ball.prototype.think = function(dt)
{
   var _loc2_ = this;
   if(_loc2_.moveState)
   {
      _loc2_.speed = Add(_loc2_.speed, Mul(dt, accel2));
   }
   if(!blnBallLost)
   {
      for(_loc3_ = 0; _loc3_ < pSet.length; _loc3_++)
      {
         var v1 = Sub(_loc2_.crd, pSet[_loc3_].headCrd);
         var v1_n = Normz(v1);
         var spd = Sub(_loc2_.speed, pSet[_loc3_].speed);
         var spd_n = Normz(spd);
         if(Nrm(v1) <= Rh + Rb && (Scal(spd_n, v1_n) < 0 || Nrm(spd) == 0))
         {
            newTrajectory = true;
            _loc2_.speed = Mul(Nrm(spd) * kElasti, Sub(spd_n, Mul(2 * Scal(spd_n, v1_n), v1_n)));
            hitSound.setPan(50 * (_loc2_.crd.x - netTop.x) / netTop.x);
            hitSound.start(0, 1);
            if(!_loc2_.moveState)
            {
               _loc2_.speed = Mul(2, _loc2_.speed);
            }
            for(_loc1_ = 0; _loc1_ < pSet.length; _loc1_++)
            {
               if(_loc1_ == _loc3_)
               {
                  pSet[_loc1_].touch++;
                  if(_loc1_ == 0 && pSet[_loc1_].touch > 3)
                  {
                     totalPoints--;
                     if(totalPoints < 0)
                     {
                        totalPoints = 0;
                     }
                  }
                  if(!pSet[_loc1_].serving)
                  {
                     blnFirstHit = false;
                  }
               }
               else
               {
                  pSet[_loc1_].touch = 0;
               }
            }
            _loc2_.moveState = true;
            if(p1.touch > 300 || p1.touch > 300 && p1.serving && blnFirstHit)
            {
               faul("p1");
            }
            else if(p2.touch > 3 || p2.touch > 1 && p2.serving && blnFirstHit)
            {
               faul("p2");
            }
         }
      }
   }
   var dx = Mul(dt, _loc2_.speed);
   var newCrd = Add(_loc2_.crd, dx);
   _loc2_.move(_loc2_.bounding(newCrd));
};
ball.prototype.move = function(v)
{
   this.crd.x = v.x;
   this.crd.y = v.y;
};
ball.prototype.syn = function()
{
   eval(this.name)._x = this.crd.x;
   eval(this.name)._y = this.crd.y;
   this.ballShadow._x = this.crd.x - 20;
   this.ballShadow._y = yFloor + (yFloor - Rb - this.crd.y) / 10;
   this.ballShadow._xscale = this.ballShadow._yscale = 100 * (this.crd.y + 800) / 1000;
};
ball.prototype.rotate = function()
{
   eval(this.name)._rotation = (this.speed.x + this.speed.y) / 2;
};
p1 = new player("player1", new Vector2d(player1._x, player1._y), 0, xFloor / 2, playerBound, _global.myVolleyBall.mcPengShadow1, false);
p2 = new player("player2", new Vector2d(player2._x, player2._y), xFloor / 2 + 25, closeEdge, playerBound, _global.myVolleyBall.mcPengShadow2, true);
b1 = new ball("ball1", new Vector2d(ball1._x, ball1._y), ballBound, _global.myVolleyBall.mcBallShape);
var pSet = new Array(p1, p2);
initialize();
restart();
