function ShowDialog()
{
   mcDialog._y = 240;
   mcDialog._x = 360;
   mcDialog.swapDepths(1010);
   mcDialog._visible = true;
}
function newSkeet()
{
   if(Plates > 0)
   {
      varNumToShoot--;
      platesFired--;
      duplicateMovieClip(mcSkeet,"n" + String(n),16384 + (100 + n));
      Skeets[Skeets.length] = eval("n" + String(n));
      skeetLaunch = new Sound(this);
      skeetLaunch.attachSound("record_launches");
      skeetLaunch.start();
      myRandomNum = random(3) + 1;
      eval("n" + String(n)).gotoAndStop(myRandomNum);
      x = random(2);
      if(x == 0)
      {
         eval("n" + String(n)).left = true;
         eval("n" + String(n))._x = -80;
         eval("n" + String(n))._y = 485 - random(50);
         eval("n" + String(n)).angle = -50 + random(25);
      }
      else
      {
         eval("n" + String(n)).right = true;
         eval("n" + String(n))._x = 790;
         eval("n" + String(n))._y = 485 - random(50);
         eval("n" + String(n)).angle = -50 + random(25);
      }
      n++;
   }
}
function newSkeet2()
{
   if(Plates > 0)
   {
      if(z < 31)
      {
         platesFired--;
         varNumToShoot--;
         duplicateMovieClip(mcSkeet,"z" + String(z),16384 + (200 + z));
         Skeets[Skeets.length] = eval("z" + String(z));
         skeetLaunch = new Sound(this);
         skeetLaunch.attachSound("record_launches");
         skeetLaunch.start();
         myRandomNum = random(3) + 1;
         eval("z" + String(z)).gotoAndStop(myRandomNum);
         y = random(2);
         if(y == 0)
         {
            eval("z" + String(z)).left = true;
            eval("z" + String(z))._x = -80;
            eval("z" + String(z))._y = 485 - random(300);
            if(eval("z" + String(z))._y > 350)
            {
               eval("z" + String(z)).angle = -50 + random(25);
            }
            else
            {
               eval("z" + String(z)).angle = -10 + random(5);
            }
         }
         else
         {
            eval("z" + String(z)).right = true;
            eval("z" + String(z))._x = 790;
            eval("z" + String(z))._y = 485 - random(300);
            if(eval("z" + String(z))._y > 350)
            {
               eval("z" + String(z)).angle = -50 + random(25);
            }
            else
            {
               eval("z" + String(z)).angle = -10 + random(5);
            }
         }
         z++;
      }
   }
}
function newSkeet3()
{
   if(Plates > 0)
   {
      if(p < 31)
      {
         platesFired--;
         varNumToShoot--;
         duplicateMovieClip(mcSkeet,"p" + String(p),16384 + (300 + p));
         Skeets[Skeets.length] = eval("p" + String(p));
         skeetLaunch = new Sound(this);
         skeetLaunch.attachSound("record_launches");
         skeetLaunch.start();
         myRandomNum = random(3) + 1;
         eval("p" + String(p)).gotoAndStop(myRandomNum);
         y = random(3);
         if(y == 0)
         {
            eval("p" + String(p)).left = true;
            eval("p" + String(p))._x = -40;
            eval("p" + String(p))._y = 485 - random(300);
            if(eval("p" + String(p))._y > 350)
            {
               eval("p" + String(p)).angle = -50 + random(25);
            }
            else
            {
               eval("p" + String(p)).angle = -10 + random(5);
            }
         }
         if(y == 1)
         {
            eval("p" + String(p)).right = true;
            eval("p" + String(p))._x = 790;
            eval("p" + String(p))._y = 485 - random(300);
            if(eval("p" + String(p))._y > 350)
            {
               eval("p" + String(p)).angle = -50 + random(25);
            }
            else
            {
               eval("p" + String(p)).angle = -10 + random(5);
            }
         }
         if(y == 2)
         {
            eval(String("p" + p)).center = true;
            eval(String("p" + p))._x = random(400) + 200;
            eval(String("p" + p))._y = 500;
            if(eval(String("p" + p))._x > 360)
            {
               eval(String("p" + p)).angle = -50;
            }
            else
            {
               eval(String("p" + p)).angle = -70;
            }
         }
         p++;
      }
   }
}
function gotIt(name)
{
   t++;
   ShotSkeet += 1;
   eval(name).removeMovieClip();
}
function removeMe(name)
{
   eval(name).removeMovieClip();
   Skeet += 1;
}
function returnGun()
{
   mcGun._x = 40;
   mcGun._y = 480;
   hasShot = false;
   fireball._alpha = 0;
}
function BuletsCount()
{
   if(Plates > -1)
   {
      varShotCnt = Plates;
   }
}
function Vector2d(ax, ay)
{
   this.x = ax;
   this.y = ay;
}
function Mul(num, v)
{
   return new Vector2d(num * v.x,num * v.y);
}
function shoot()
{
   hasShot = true;
   mcShoot._x = mcGun.gun.x - 20;
   mcShoot._y = mcGun.gun.y;
   mcShoot.gotoAndPlay(1);
   if(_global.mySkeetShoot.numDead == 0)
   {
      shotMiss = new Sound(this);
      shotMiss.attachSound("shoot_and_miss");
      shotMiss.start();
   }
   fireball._alpha = 100;
   fireball._rotation = mcPitch._rotation;
   fireball.firePuff.play();
}
function Holding()
{
   mcHolding._y = -300;
   holdEnd = true;
   PlayGame = true;
   PlayGame2 = true;
}
function Scores()
{
   var _loc1_ = _global;
   if(tScores < 1000)
   {
      _loc1_.mySkeetShoot.varScores = tScores;
   }
   if(tScores > 999 and tScores < 10000)
   {
      _loc1_.mySkeetShoot.varScores = tScores;
   }
   if(tScores > 9999)
   {
      _loc1_.mySkeetShoot.varScores = tScores;
   }
}
function timeLeft()
{
   if(secLeft < 10)
   {
      varTimeLeft = "     " + allTime + " : 0" + secLeft;
   }
   else
   {
      varTimeLeft = "     " + allTime + " : " + secLeft;
   }
   if(nextTime > 0)
   {
      nextTime -= 8;
   }
   else
   {
      nextTime = 240;
      secLeft -= 1;
      if(secLeft < 0)
      {
         allTime -= 1;
         secLeft = 59;
      }
   }
}
function DoubleKill()
{
   Killed = 0;
   i = 0;
   while(i < Skeets[i].length)
   {
      trace("RunningDK");
      if(Skeets[i].hitTest(mcMiniSight))
      {
         Skeets[i].play();
         Killed++;
      }
      i++;
   }
   trace("RunningDK " + Killed);
   switch(Killed)
   {
      case 0:
      case 1:
         if(Skeets[i]._xscale < 100 and Skeets[i]._xscale > 75)
         {
            mcShowScores.Graphic.varScores = "25";
            tScores += 25;
         }
         if(Skeets[i]._xscale < 75 and Skeets[i]._xscale > 50)
         {
            mcShowScores.Graphic.varScores = "50";
            tScores += 50;
         }
         if(Skeets[i]._xscale < 50 and Skeets[i]._xscale > 25)
         {
            mcShowScores.Graphic.varScores = "75";
            tScores += 75;
         }
         if(Skeets[i]._xscale < 25 and Skeets[i]._xscale > 5)
         {
            mcShowScores.Graphic.varScores = "100";
            tScores += 100;
         }
         mcShowScores._x = Skeets[i]._x;
         mcShowScores._y = Skeets[i]._y - 50;
         mcShowScores.play();
         break;
      case 2:
         mcShowScores.Graphic.varScores = "500";
         tScores += 450;
         mcShowScores._x = Skeets[i]._x;
         mcShowScores._y = Skeets[i]._y - 50;
         mcShowScores.play();
      default:
         return;
   }
}
function GoodShot()
{
   shootingGood = new Sound(this);
   shootingGood.attachSound("shoot_and_hit");
   Shans = ShotSkeet * 100 / PlateCnt;
   Bonus = 0;
}
function Pause()
{
   mcPause.varPause = second;
   if(mSecond > 0)
   {
      mSecond -= 10;
   }
   if(mSecond < 10)
   {
      mSecond = 240;
      second -= 1;
   }
}
_global.mySkeetShoot._y += 10;
stop();
numDead = 0;
var numPointsPresented = 449409;
var myLevel = 1;
var varTarget = 0;
nextRoundTarget = 12;
var Plates = 20;
var time = 20;
mySpeed = 15;
mySpeed2 = 15;
mcHolding.Alpha._visible = false;
mcGameOver._visible = false;
var myLevel = 1;
var dt = 0.03333333333333333;
var n = 1;
z = 0;
p = 1;
t = 0;
x = 0;
var ball_speed = 300;
var varNumToShoot = Plates;
var platesFired = Plates;
var PlateCnt = 0;
var Bonus = 0;
var Shans = 0;
var Killed = 0;
hitPlates = 0;
PlateCnt = 0;
Total = 0;
var left = false;
var right = false;
var PlayGame = false;
var ShotSkeet = 0;
var Skeet = 0;
var holdEnd = false;
var HoldScores = 300;
var GameOver = false;
var Total = 0;
var a = 0;
var Skeets = new Array();
var fire = new Object();
var tScores = 0;
var hold = 5;
var minHold = 250;
var nextTime = 240;
var allTime = 5;
var secLeft = 0;
var second = 60;
var mSecond = 240;
fire.bulletFire = "fireball";
fire.speed = Mul(ball_speed,dir);
controler.onEnterFrame = function()
{
   if(!hasShot)
   {
   }
};
