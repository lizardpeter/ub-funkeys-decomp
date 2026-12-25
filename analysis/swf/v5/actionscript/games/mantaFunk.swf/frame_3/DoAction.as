function gamePause(flag)
{
   if(flag == true)
   {
      trace("paused true");
      pauser = true;
   }
   else
   {
      trace("paused false");
      unpause();
      pauser = false;
   }
}
function health()
{
   if(manta._currentframe <= 52)
   {
      alive = false;
      stopDrag();
      manta.gotoAndPlay("death");
      sack.gotoAndPlay("death");
      gift._alpha = 0;
   }
}
function gameover()
{
   if(score > lowscore)
   {
      gotoAndStop("newhigh");
      play();
   }
   else
   {
      _parent.gameOver(score);
   }
}
function sound(va1, var2)
{
   if(soundson == true)
   {
      sounds.gotoAndPlay([var1 + random(var2) + 1]);
   }
}
function unpause()
{
   trace("inside unpause function");
   trace("currentFrame: " + _currentframe);
   if(_currentframe == 30)
   {
      play();
      return undefined;
   }
   startDrag("dot",1);
   pauser = false;
   alive = true;
   pausedMC._x = 1600;
   trace("this is velyTemp: " + velytemp + ", " + velxtemp);
   velx = velxtemp;
   vely = velytemp;
   pauserOnce = false;
   manta.gotoAndPlay(1);
   if(soundson == true)
   {
   }
}
globalSound = new Sound(this);
globalSound.attachSound();
_parent.gameStart(true);
startDrag("dot",1);
accx = 0.2;
accy = 0.12;
alive = true;
vely = 0;
velx = 0;
tely = 0;
telx = 0;
velxtemp = 0;
velytemp = 0;
pauserOnce = false;
giftgo = true;
giftgo2 = false;
gift.gotoAndPlay(1);
giftgoup = 20;
giftgodown = 0;
gshadowx = 0;
gshadowy = 0;
m4now = true;
piece = "broc";
piecenum = 1;
piecehit = "broc";
deathpiece = "nope";
deathVar = true;
depth1front = true;
depth2front = true;
healthcount = 0;
happy.bar._x = 205;
levelcount = 0;
bosscount = 0;
boss = false;
shoot = false;
username = "";
bossbar._alpha = 0;
bosshits = 0;
santa._x = 1400;
gift.gotoAndStop(1);
lives.gotoAndStop(deaths);
trace("t2" + gift._yscale + ", " + gift._xscale);
pauser = false;
happy.gotoAndStop(1);
onEnterFrame = function()
{
   if(_parent == null)
   {
      pauser = true;
   }
   var _loc2_;
   if(alive == true)
   {
      if(velx <= 8 + level * 2)
      {
         velx += accx;
         vely += accy;
      }
      if(boss == false)
      {
         if(levelcount > 800)
         {
            level++;
            levelBoard.play();
            levelBoard.levelUp.levelText = "Level " + level;
            if(levelvar <= 9)
            {
               levelvar++;
               trace("levelvar: " + levelvar);
            }
            if(soundson == true)
            {
               levelUpSound = new Sound(soundHolder);
               levelUpSound.attachSound("Level_Up");
               levelUpSound.start();
            }
            levelcount = 0;
         }
         else
         {
            levelcount++;
         }
         tracer.text = "level " + level;
         if(bosscount > 900)
         {
            boss = true;
            if(soundson)
            {
               sharkAppearsSound = new Sound(soundHolder);
               sharkAppearsSound.attachSound("Shark_Appears");
               sharkAppearsSound.start();
            }
         }
         else
         {
            bosscount++;
         }
      }
      if(boss == true)
      {
         if(manta.hitTest(santa.whipspot))
         {
            if(manta._currentframe <= 52)
            {
               sharkAttackSound = new Sound(soundHolder);
               sharkAttackSound.attachSound("Shark_Attack");
               sharkAttackSound.start();
               bosshits--;
            }
         }
         if(gift.hitTest(santa.hitspot) and shoot == false)
         {
            if(bosshits < level)
            {
               santa.gotoAndPlay("shot");
               if(soundson == true)
               {
                  tankHitSound = new Sound(soundHolder);
                  tankHitSound.attachSound("Tank_Hits_A_Shark");
                  tankHitSound.start();
               }
               bonus.bonusinner.bonusinner2 = random(100) * level;
               bonus._x = santa._x - 20;
               bonus._y = santa._y + 30;
               bonus.play();
               gift._x = 900;
               gift.giftinner.gotoAndPlay(random(19) + 1);
               bosshits++;
            }
            else
            {
               alive = true;
               boss = false;
               bosscount = 0;
               gift._x = 1400;
               bonus.bonusinner.bonusinner2 = random(100) * 5 * level;
               bonus._x = santa._x - 20;
               bonus._y = santa._y + 30;
               bonus.play();
               if(soundson == true)
               {
                  sharkDiesSound = new Sound(soundHolder);
                  sharkDiesSound.attachSound("Shark_Dies");
                  sharkDiesSound.start();
               }
               gift.giftinner.gotoAndPlay(random(9));
               bossbar.gotoAndStop(1);
               bosshits = 0;
            }
         }
         if(shoot == false && giftgo2 == false)
         {
            gift._x += 15;
            gift._y += 2;
         }
         else
         {
            gift._x = sack._x - 10;
            gift._y = sack._y - 25;
         }
         if(gift._x >= 1000)
         {
            gift._x = sack._x - 10;
            gift._y = sack._y - 25;
            shoot = true;
         }
         if(random(40) == 1 && santa._currentframe < 12)
         {
            santa.gotoAndPlay("whip");
         }
         if(santa._x > 1200)
         {
            gift._x = 900;
            _loc2_ = new mx.transitions.Tween(santa,"_y",easeOut,santa._y,280,1,true);
            _loc2_ = new mx.transitions.Tween(santa,"_x",easeOut,1000,500,1,true);
            if(soundson == true)
            {
            }
            bossbar._alpha = 100;
            santa._alpha = 100;
         }
         if(random(40) == 1)
         {
            trace("MOVE SANTA!");
            _loc2_ = new mx.transitions.Tween(santa,"_y",easeOut,santa._y,manta._y + 30,2,true);
            _loc2_ = new mx.transitions.Tween(santa,"_x",easeOut,santa._x,random(100) + 450,2,true);
         }
      }
      else if(santa._alpha >= 1)
      {
         santa._alpha -= 5;
         santa._x += 10;
         santa._y += 3;
         bossbar._alpha -= 5;
      }
      if(santa._alpha <= 3)
      {
         santa._x = 1300;
      }
   }
   else if(velx >= 0 && pauser == false)
   {
      velx += accx * -1;
      vely += accy * -1;
      shad._alpha = 0;
      sshad._alpha = 0;
   }
   if(pauser == true)
   {
      if(pauserOnce == false)
      {
         manta.stop();
         shad.stop();
         pauserOnce = true;
         stopDrag();
         trace("within pause motion");
         trace("THIS is vel: " + vely + ", " + velx);
         velxtemp = velx;
         velytemp = vely;
         trace("THIS is temps after: " + velytemp + ", " + velxtemp);
         velx = 0;
         vely = 0;
         happy.stop();
         alive = false;
      }
   }
   if(house._x <= -300)
   {
      house.gotoAndStop(random(levelvar) + 1);
      house._xscale = 110;
      house._yscale = 110;
      house._y = 370;
      house._x = 931;
      house.anenome.gotoAndStop("idle");
   }
   if(coral1._x <= -235)
   {
      coral1._x = 883;
      coral1._y = -41;
   }
   if(sand._x <= -501)
   {
      trace("y: " + sand._y);
      sand._x += 1000;
      sand._y += 600;
   }
   if(coral2._x <= -540)
   {
      coral2._x = 578;
      coral2._y = 381;
   }
   if(truck._x <= -1350 && boss == false)
   {
      truck._y = 500 - random(30);
      truck._x = 912;
      truck._xscale = 100;
      truck._yscale = 100;
      truck.gotoAndStop(random(levelvar) + 1);
   }
   if(truck2._x <= -2600 && boss == false)
   {
      truck2._y = 800 - random(100);
      truck2._x = 1266;
      truck2._xscale = 110;
      truck2._yscale = 110;
      truck2.gotoAndStop(random(levelvar) + 1);
   }
   if(lamp._x <= -1000)
   {
      lamp._y = 285;
      lamp._x = 865;
      lamp._xscale = 110;
      lamp._yscale = 110;
   }
   if(light._x <= -1000)
   {
      light._y = 330;
      light._x = 865;
      light._xscale = 110;
      light._yscale = 110;
   }
   if(tree2._x <= -100)
   {
      tree2._x = 810;
      tree2._y = 200;
   }
   if(tree1._x <= -400)
   {
      tree1._x = 810;
      tree1._y = 300;
   }
   trace("manta x: " + manta._x);
   if(manta._y >= 481)
   {
      manta._y = 480;
   }
   if(manta._x >= 721)
   {
      manta._x = 720;
   }
   if(giftgo2 == true && boss == false)
   {
      giftgo = false;
      if(gift._currentframe <= 1)
      {
         trace("GO PLAY FOOL");
         gift.gotoAndPlay(2);
      }
      gift._x -= 3;
   }
   else if(boss == false)
   {
      gift._x = sack._x - 10;
      gift._y = sack._y - 25;
      giftgo = true;
   }
   house._x -= velx / 2;
   house._y -= vely / 2;
   coral1._x -= velx;
   coral1._y -= vely;
   coral2._x -= velx / 2;
   coral2._y -= vely / 2;
   sand._x -= velx / 2;
   sand._y -= vely / 2;
   truck._y -= vely / 2;
   truck._x -= velx / 2;
   truck2._y -= vely / 2;
   truck2._x -= velx / 2;
   lamp._x -= velx;
   lamp._y -= vely;
   light._y -= vely;
   light._x -= velx;
   tree2._x -= velx / 2;
   tree2._y -= vely / 2;
   tree1._x -= velx / 2;
   tree1._y -= vely / 2;
   if(alive == true)
   {
      if(happy._currentframe == 600)
      {
         energyLowSound = new Sound(soundHolder);
         energyLowSound.attachSound("Energy_Is_Low");
         energyLowSound.start(0,3);
      }
      if(healthcount >= 4)
      {
         happy.play();
         healthcount = 0;
      }
      else
      {
         healthcount++;
      }
      if(happy._currentframe == 750)
      {
         health();
      }
   }
   if(alive == true)
   {
      manta._x -= (manta._x - dot._x) / 12;
      manta._y -= (manta._y - dot._y) / 12;
      sack._x -= (sack._x - manta._x + 16) / 10;
      sack._y -= (sack._y - manta._y) / 10;
      shad._x = manta._x + 22;
      shad._y = manta._y + 100;
      sshad._y = sack._y + 90;
      sshad._x = sack._x + 10;
      controlX = manta._x - 2;
      controlY = manta._y + 30;
      sackstartx = sack._x - 9;
      sackstarty = sack._y + 30;
      controlX = manta._x + 24;
      controlY = manta._y + 45;
      sackstartx = sack._x - 7;
      sackstarty = sack._y + 30;
   }
   if(gift.hitspot.hitTest(house.hitspot) && gift._currentframe > 15 and gift._currentframe < 36)
   {
      bonus._x = house._x;
      bonus._y = house._y - 50;
      gift._x = -1000;
      gshad._x = -1000;
      house.chim.gotoAndPlay(2);
      house.anenome.gotoAndStop("catch");
      if(soundson == true)
      {
         throwHitSound = new Sound(soundHolder);
         throwHitSound.attachSound("Musical_Tree_1");
         throwHitSound.start();
      }
      trace("add to score");
      trace("score: " + score);
      bonus.bonusinner.bonusinner2 = house._currentframe * 50;
      bonus.play();
      piecehit = piece;
      happy.gotoAndPlay(happy._currentframe - 250);
   }
   if(manta.mantahit.hitTest(light.hitspot))
   {
      if(manta._currentframe <= 52)
      {
         trace("manta" + manta._currentframe);
         alive = false;
         stopDrag();
         manta.gotoAndPlay("death");
         sack.gotoAndPlay("death");
         light.gotoAndPlay("death");
         if(soundson == true)
         {
            crashSound = new Sound(soundHolder);
            crashSound.attachSound("Tank_Hits_A_Vine-Shell");
            crashSound.start();
         }
         gift._alpha = 0;
      }
   }
   if(manta.mantahit.hitTest(tree1.hitspot))
   {
      if(manta._currentframe <= 52)
      {
         trace("manta" + manta._currentframe);
         alive = false;
         stopDrag();
         manta.gotoAndPlay("death");
         sack.gotoAndPlay("death");
         if(soundson == true)
         {
            sounds.gotoAndPlay("crash");
            crashSound = new Sound(soundHolder);
            crashSound.attachSound("Tank_Hits_A_Vine-Shell");
            crashSound.start();
         }
         gift._alpha = 0;
      }
   }
   if(manta.mantahit.hitTest(truck.hitspot))
   {
      if(manta._currentframe <= 52)
      {
         trace("manta" + manta._currentframe);
         alive = false;
         stopDrag();
         manta.gotoAndPlay("death");
         sack.gotoAndPlay("death");
         if(soundson == true)
         {
            crashSound = new Sound(soundHolder);
            crashSound.attachSound("Tank_Hits_A_Vine-Shell");
            crashSound.start();
         }
         gift._alpha = 0;
         truck.bike.gotoAndPlay(2);
      }
   }
   if(manta.mantahit.hitTest(truck2.hitspot))
   {
      if(manta._currentframe <= 52)
      {
         trace("manta" + manta._currentframe);
         alive = false;
         stopDrag();
         manta.gotoAndPlay("death");
         sack.gotoAndPlay("death");
         if(soundson == true)
         {
            crashSound = new Sound(soundHolder);
            crashSound.attachSound("Tank_Hits_A_Vine-Shell");
            crashSound.start();
         }
         gift._alpha = 0;
         truck2.bike.gotoAndPlay(2);
      }
   }
   if(manta.hitTest(truck))
   {
      if(manta._y + 70 > truck._y && depth1front == true)
      {
         truck.swapDepths(depth1);
         depth1front = false;
      }
   }
   else if(depth1front == false)
   {
      truck.swapDepths(depth1);
      depth1front = true;
   }
   if(manta.hitTest(truck2))
   {
      if(manta._y + 80 > truck2._y && depth2front == true)
      {
         truck2.swapDepths(depth2);
         depth2front = false;
      }
   }
   else if(depth2front == false)
   {
      truck2.swapDepths(depth2);
      depth2front = true;
   }
};
this.onMouseDown = function()
{
   if(giftgo == true && alive == true && boss == false)
   {
      gift.swapDepths(depth3);
      if(soundson == true)
      {
         trace("what sound happens here?");
         throwingItemSound = new Sound(soundHolder);
         throwingItemSound.attachSound("Throwing_Item");
         throwingItemSound.start();
      }
      giftgo2 = true;
      gift.swapDepths(_root.depthhigh);
      gift.gotoAndPlay(2);
   }
   if(boss == true && shoot == true)
   {
      shoot = false;
      trace("shoot?");
   }
};
soundbutt.onPress = function()
{
   if(soundson == true)
   {
      soundson = false;
   }
   else
   {
      soundson = true;
      soundsloop.gotoAndPlay(1);
   }
};
stop();
