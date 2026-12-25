function gameloop()
{
   var _loc1_ = _global;
   var _loc2_ = this;
   if(_parent == undefined)
   {
      gotoAndStop(67);
   }
   if(!pausedPlay)
   {
      if(lpfiring)
      {
         if(llastpi < enemyarray.length)
         {
            tempmiss = new PlayerMissile(enemyarray[llastpi].x,enemyarray[llastpi].y,"L",1);
            pmissilearray.push(tempmiss);
            llastpi++;
         }
         else
         {
            llastpi = 0;
            lpfiring = false;
         }
      }
      if(rpfiring)
      {
         if(rlastpi < enemyarray.length)
         {
            tempmiss = new PlayerMissile(enemyarray[rlastpi].x,enemyarray[rlastpi].y,"R",1);
            pmissilearray.push(tempmiss);
            rlastpi++;
         }
         else
         {
            rlastpi = 0;
            rpfiring = false;
         }
      }
      i = 0;
      while(i < pmissilearray.length)
      {
         movepmissile(i);
         if(testimpacttarget(pmissilearray[i].x,pmissilearray[i].y,pmissilearray[i].tx,pmissilearray[i].ty,2))
         {
            pmexplode(i);
         }
         i++;
      }
      if(enemyarray.length < maxEnemies)
      {
         if(Math.round(Math.random() * 10) == 2)
         {
            tempenemy = new Enemy(0,0,0,0,0,0,0,0,0,0);
            enemyarray.push(tempenemy);
         }
      }
      i = 0;
      while(i < enemyarray.length)
      {
         specialenemy(i);
         moveenemy(i);
         checkenemy(i);
         i++;
      }
      if(WaveEnemiesLeft < 1)
      {
         newLevel();
         sinkships();
         checkend();
      }
      if(lammo == 0 and rammo == 0 and (lpammo == 0 or ldestroyer == 0) and (rpammo == 0 or rdestroyer == 0))
      {
         if(myPauseButton.myOutofAmoClip == undefined)
         {
            myPauseButton.createEmptyMovieClip("myOutofAmoClip",235835);
            gamecountdown = 100;
            myPauseButton.myOutofAmoClip.onEnterFrame = function()
            {
               gamecountdown--;
               if(gamecountdown <= 0)
               {
                  if(lammo == 0 and rammo == 0 and (lpammo == 0 or ldestroyer == 0) and (rpammo == 0 or rdestroyer == 0))
                  {
                     gamestate = 2;
                     bsound.stop();
                     asound.stop();
                     myGameOver();
                  }
                  else
                  {
                     this.removeMovieClip();
                  }
               }
            };
         }
      }
   }
   if(_loc1_.myMissleGame[ename + mnum].x > 850 or _loc1_.myMissleGame[ename + mnum].x < -50 or _loc1_.myMissleGame[ename + mnum].y > 650 or _loc1_.myMissleGame[ename + mnum].y < -50)
   {
      _loc1_.myMissleGame[ename + mnum].gotoAndPlay(2);
   }
   if(_loc1_.myMissleGame["playershot" + _loc2_.missilenumber].x > 850 or _loc1_.myMissleGame["playershot" + _loc2_.missilenumber].x < -50 or _loc1_.myMissleGame["playershot" + _loc2_.missilenumber].y > 650 or _loc1_.myMissleGame["playershot" + _loc2_.missilenumber].y < -50)
   {
      _loc1_.myMissleGame["playershot" + _loc2_.missilenumber].gotoAndPlay(2);
   }
   if(rdestroyer == 0)
   {
      rightdestroyer.gotoAndStop(3);
   }
   if(ldestroyer == 0)
   {
      leftdestroyer.gotoAndStop(3);
   }
}
function gamePause(flag)
{
   if(flag == true)
   {
      pausedPlay = true;
   }
   else
   {
      pausedPlay = false;
   }
}
function acquiretarget()
{
   i = Math.floor(Math.Random() * targetarray.length);
   targetx = targetarray[i] + Math.floor(Math.Random() * 60) - Math.floor(Math.Random() * 60);
   if(targetx < 0)
   {
      targetx = 0;
   }
   if(targetx > xmax)
   {
      targetx = xmax;
   }
   return targetx;
}
function checkbombers()
{
   bombersfound = 0;
   i = 0;
   while(i < enemyarray.length)
   {
      ename = enemyarray[i].ename;
      if(ename == "bomber" || ename == "bomber_right")
      {
         bombersfound++;
      }
      i++;
   }
   return bombersfound;
}
function checkend()
{
   if(cargo1 == 0 && cargo2 == 0 && cargo3 == 0 && cargo4 == 0)
   {
      gamestate = 2;
      bsound.stop();
      asound.stop();
      _parent.setScore(myScore);
      _parent.gameOver(myScore);
   }
}
function checkenemy(i)
{
   if(testimpacttarget(enemyarray[i].x,enemyarray[i].y,enemyarray[i].tx,enemyarray[i].ty,2))
   {
      mnum = enemyarray[i].enumber;
      ename = enemyarray[i].ename;
      tx = enemyarray[i].x;
      ty = enemyarray[i].y;
      if(tx < shipX1 + 60 && tx > shipX1 - 60)
      {
         if(ldestroyer == 1)
         {
            leftdestroyer.cracks._alpha = 100;
            ldestroyer = 2;
         }
         else if(ldestroyer == 2)
         {
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX1)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            player_death.start();
            lammo = 0;
            lpammo = 0;
            sy = leftdestroyer._y;
            sy++;
            leftdestroyer.gotoAndStop(3);
            ldestroyer = 0;
         }
      }
      else if(tx < shipX2 + 40 && tx > shipX2 - 40)
      {
         if(cargo1 == 1)
         {
            ship1.gotoAndStop(2);
            cargo1 = 2;
         }
         else if(cargo1 == 2)
         {
            player_death.start();
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX2)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            sy = ship1._y;
            sy++;
            ship1.gotoAndStop(3);
            cargo1 = 0;
         }
      }
      else if(tx < shipX3 + 40 && tx > shipX3 - 40)
      {
         if(cargo2 == 1)
         {
            ship2.gotoAndStop(2);
            cargo2 = 2;
         }
         else if(cargo2 == 2)
         {
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX3)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            player_death.start();
            sy = ship2._y;
            sy++;
            ship2.gotoAndStop(3);
            cargo2 = 0;
         }
      }
      else if(tx < shipX4 + 40 && tx > shipX4 - 40)
      {
         if(cargo3 == 1)
         {
            ship3.gotoAndStop(2);
            cargo3 = 2;
         }
         else if(cargo3 == 2)
         {
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX4)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            player_death.start();
            sy = ship3._y;
            sy++;
            ship3.gotoAndStop(3);
            cargo3 = 0;
         }
      }
      else if(tx < shipX5 + 40 && tx > shipX5 - 40)
      {
         if(cargo4 == 1)
         {
            ship4.gotoAndStop(2);
            cargo4 = 2;
         }
         else if(cargo4 == 2)
         {
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX5)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            player_death.start();
            sy = ship4._y;
            sy++;
            ship4.gotoAndStop(3);
            cargo4 = 0;
         }
      }
      else if(tx < shipX6 + 60 && tx > shipX6 - 60)
      {
         if(rdestroyer == 1)
         {
            rightdestroyer.cracks._alpha = 100;
            rdestroyer = 2;
         }
         else if(rdestroyer == 2)
         {
            count = 0;
            while(count < targetarray.length)
            {
               if(targetarray[count] == shipX6)
               {
                  targetarray.splice(count,1);
                  break;
               }
               count++;
            }
            player_death.start();
            rammo = 0;
            rpammo = 0;
            sy = rightdestroyer._y;
            sy++;
            rightdestroyer.gotoAndStop(3);
            rdestroyer = 0;
         }
      }
      _global.myMissleGame[ename + mnum].removeMovieClip();
      if(enemyarray[i].warhead)
      {
         if(!(ty == 0 and tx == 0))
         {
            tempexp = new Explosion(tx,ty);
         }
         exparray.push(tempexp);
      }
      enemyarray.splice(i,1);
      WaveEnemiesLeft--;
   }
   k = 0;
   while(k < exparray.length)
   {
      num = exparray[k].expnum;
      ename = exparray[k].ename;
      frame = _global.myMissleGame["baseexplosion" + num]._currentframe;
      ex = _global.myMissleGame["baseexplosion" + num]._x;
      ey = _global.myMissleGame["baseexplosion" + num]._y;
      radius = (15 + 10 * frame) / 2;
      impdistance = testimpacttarget(enemyarray[i].x,enemyarray[i].y,ex,ey,radius);
      if(testimpacttarget(enemyarray[i].x,enemyarray[i].y,ex,ey,radius))
      {
         ename = enemyarray[i].ename;
         mnum = enemyarray[i].enumber;
         tx = enemyarray[i].x;
         ty = enemyarray[i].y;
         _global.myMissleGame[ename + mnum].gotoAndPlay(2);
         tempexp = new Explosion(tx,ty);
         exparray.push(tempexp);
         enemyarray.splice(i,1);
         changeScore(enemyarray[i].points * gamelevel);
         if(ename == "ammo")
         {
            bonusHit.start();
            if(!rdestroyer == 0)
            {
               rammo += 5;
               rightPU.gotoAndPlay(2);
            }
            if(!ldestroyer == 0)
            {
               lammo += 5;
               leftPU.gotoAndPlay(2);
            }
         }
         if(ename == "sheild")
         {
            bonusHit.start();
            healing.gotoAndPlay(2);
            i = 1;
            while(i < 5)
            {
               if(eval("cargo" + i) == 2)
               {
                  set("cargo" + i,1);
                  eval("ship" + i).gotoAndStop(1);
               }
               i++;
            }
            if(rdestroyer == 2)
            {
               rdestroyer = 1;
               rightdestroyer.cracks._alpha = 0;
            }
            if(ldestroyer == 2)
            {
               ldestroyer = 1;
               leftdestroyer.cracks._alpha = 0;
            }
         }
         if(ename == "missleBonus")
         {
            bonusHit.start();
            if(!rdestroyer == 0 and rpammo == 0)
            {
               rpammo += 1;
            }
            if(!ldestroyer == 0 and lpammo == 0)
            {
               lpammo += 1;
            }
         }
         if(ename == "pointBonus")
         {
            bonusHit.start();
            changeScore(100);
         }
         else if(ename == "redmissile")
         {
            changeScore(3 * gamelevel);
         }
         else if(ename == "bomber")
         {
            changeScore(4 * gamelevel);
         }
         else if(ename == "bomber_right")
         {
            changeScore(12 * gamelevel);
         }
         else if(ename == "gpbomb")
         {
            cahngeScore(1 * gamelevel);
         }
         WaveEnemiesLeft--;
      }
      k++;
   }
}
function changeScore(numThings)
{
   myScore += numThings;
   mcScore.txtScore.text = myScore;
}
function computeptarget(i)
{
   var _loc1_ = i;
   ex = enemyarray[_loc1_].x;
   ey = enemyarray[_loc1_].y;
   etx = enemyarray[_loc1_].tx;
   ety = enemyarray[_loc1_].ty;
   ev = enemyarray[_loc1_].ev;
   exl = etx - ex;
   eyl = ety - ey;
   hlength = Math.sqrt(exl * xl + eyl * yl) / (ev + (gamelevel - 1) / 4);
   if(hlength >= 1)
   {
      enx = exl / hlength + ex;
      eny = eyl / hlength + ey;
   }
   else
   {
      enx = tx;
      eny = ty;
   }
   ptx = enx;
   pty = eny;
}
function Enemy(mypick, optiona, optionb, optionc, optiond, optione)
{
   var _loc1_ = this;
   if(mypick > 0)
   {
      _loc1_.picked = mypick;
   }
   else
   {
      _loc1_.picked = Math.round(Math.random() * 8);
   }
   if(_loc1_.picked == 4 || _loc1_.picked == 5)
   {
      if(checkbombers() >= gamelevel)
      {
         _loc1_.picked = 1;
      }
   }
   var _loc2_;
   switch(_loc1_.picked)
   {
      case 4:
         _loc1_.ename = "bomber";
         _loc1_.x = -50;
         _loc1_.y = random(130) + 80;
         _loc1_.tx = 800;
         _loc1_.ty = random(130) + 80;
         _loc1_.enumber = enemynum;
         _loc1_.evelocity = evelocity / 2;
         _loc1_.warhead = false;
         enemynum++;
         duplicateMovieClip("bomber","bomber" + _loc1_.enumber,16384 + _loc1_.enumber);
         setProperty("bomber" + _loc1_.enumber, _X, _loc1_.x);
         setProperty("bomber" + _loc1_.enumber, _Y, _loc1_.y);
         return;
      case 5:
         _loc1_.ename = "bomber_right";
         _loc1_.tx = -50;
         _loc1_.y = random(150) + 80;
         _loc1_.x = 800;
         _loc1_.ty = random(150) + 80;
         _loc1_.enumber = enemynum;
         _loc1_.evelocity = evelocity / 2;
         _loc1_.warhead = false;
         enemynum++;
         duplicateMovieClip("bomber_right","bomber_right" + _loc1_.enumber,16384 + _loc1_.enumber);
         setProperty("bomber_right" + _loc1_.enumber, _X, _loc1_.x);
         setProperty("bomber_right" + _loc1_.enumber, _Y, _loc1_.y);
         return;
      case 6:
         _loc1_.ename = "gpbomb";
         _loc1_.tx = optionc;
         _loc1_.y = optionb;
         _loc1_.x = optiona;
         _loc1_.ty = optiond;
         _loc1_.enumber = enemynum;
         _loc1_.evelocity = evelocity + speedBooster * Math.random();
         _loc1_.warhead = true;
         enemynum++;
         _loc1_.tangle = getangle(_loc1_.x,_loc1_.y,_loc1_.tx,_loc1_.ty) + 180;
         duplicateMovieClip("gpbomb","gpbomb" + _loc1_.enumber,16384 + _loc1_.enumber);
         setProperty("gpbomb" + _loc1_.enumber, _X, _loc1_.x);
         setProperty("gpbomb" + _loc1_.enumber, _Y, _loc1_.y);
         setProperty("gpbomb" + _loc1_.enumber, _rotation, _loc1_.tangle);
         return;
      case 7:
         _loc2_ = random(8);
         if(_loc2_ == 1)
         {
            _loc1_.ename = "sheild";
            _loc1_.tx = -50;
            _loc1_.y = random(150) + 60;
            _loc1_.x = 800;
            _loc1_.ty = random(150) + 35;
            _loc1_.enumber = enemynum;
            _loc1_.evelocity = evelocity;
            _loc1_.warhead = false;
            enemynum++;
            duplicateMovieClip("sheild","sheild" + _loc1_.enumber,16384 + _loc1_.enumber);
            setProperty("sheild" + _loc1_.enumber, _X, _loc1_.x);
            setProperty("sheild" + _loc1_.enumber, _Y, _loc1_.y);
         }
         else if(_loc2_ == 2)
         {
            _loc1_.ename = "pointBonus";
            _loc1_.tx = -50;
            _loc1_.y = random(150) + 60;
            _loc1_.x = 800;
            _loc1_.ty = random(150) + 35;
            _loc1_.enumber = enemynum;
            _loc1_.evelocity = evelocity;
            _loc1_.warhead = false;
            enemynum++;
            duplicateMovieClip("pointBonus","pointBonus" + _loc1_.enumber,16384 + _loc1_.enumber);
            setProperty("pointBonus" + _loc1_.enumber, _X, _loc1_.x);
            setProperty("pointBonus" + _loc1_.enumber, _Y, _loc1_.y);
         }
         else if(_loc2_ == 3)
         {
            _loc1_.ename = "ammo";
            _loc1_.tx = -50;
            _loc1_.y = random(150) + 60;
            _loc1_.x = 800;
            _loc1_.ty = random(150) + 35;
            _loc1_.enumber = enemynum;
            _loc1_.evelocity = evelocity;
            _loc1_.warhead = false;
            enemynum++;
            duplicateMovieClip("ammo","ammo" + _loc1_.enumber,16384 + _loc1_.enumber);
            setProperty("ammo" + _loc1_.enumber, _X, _loc1_.x);
            setProperty("ammo" + _loc1_.enumber, _Y, _loc1_.y);
         }
         else if(_loc2_ == 4)
         {
            _loc1_.ename = "missleBonus";
            _loc1_.tx = -50;
            _loc1_.y = random(150) + 60;
            _loc1_.x = 800;
            _loc1_.ty = random(150) + 35;
            _loc1_.enumber = enemynum;
            _loc1_.evelocity = evelocity;
            _loc1_.warhead = false;
            enemynum++;
            duplicateMovieClip("missleBonus","missleBonus" + _loc1_.enumber,16384 + _loc1_.enumber);
            setProperty("missleBonus" + _loc1_.enumber, _X, _loc1_.x);
            setProperty("missleBonus" + _loc1_.enumber, _Y, _loc1_.y);
         }
         return;
      default:
         _loc1_.ename = "redmissile";
         _loc1_.x = random(xmax) + 1;
         _loc1_.y = 1;
         _loc1_.tx = acquiretarget();
         _loc1_.ty = ymaxEnemy;
         _loc1_.enumber = enemynum;
         _loc1_.evelocity = evelocity + speedBooster * Math.random();
         _loc1_.warhead = true;
         enemynum++;
         _loc1_.tangle = getangle(_loc1_.x,_loc1_.y,_loc1_.tx,_loc1_.ty) + 180;
         duplicateMovieClip("redmissile","redmissile" + _loc1_.enumber,16384 + _loc1_.enumber);
         setProperty("redmissile" + _loc1_.enumber, _X, _loc1_.x);
         setProperty("redmissile" + _loc1_.enumber, _Y, _loc1_.y);
         setProperty("redmissile" + _loc1_.enumber, _rotation, _loc1_.tangle);
         return;
   }
}
function Explosion(x, y)
{
   var _loc1_ = this;
   _loc1_.expnum = expnum;
   enemy_missle_explode.start();
   duplicateMovieClip(baseexplosion,"baseexplosion" + _loc1_.expnum,16384 + _loc1_.expnum);
   setProperty("baseexplosion" + _loc1_.expnum, _X, x);
   setProperty("baseexplosion" + _loc1_.expnum, _Y, y);
   _global.myMissleGame["baseexplosion" + _loc1_.expnum]._expnum = _loc1_.expnum;
   expnum++;
}
function myGameOver()
{
   _parent.setScore(myScore);
   _parent.gameOver(myScore);
}
function getangle(ox, oy, tx, ty)
{
   tbase = tx - ox;
   theight = ty - oy;
   hypot = Math.sqrt(tbase * tbase + theight * theight);
   res = Math.atan(theight / tbase);
   res = res * 180 / 3.141592653589793;
   if(tbase >= 0)
   {
      if(theight >= 0)
      {
         res -= 90;
      }
      else
      {
         res -= 90;
      }
   }
   else if(theight >= 0)
   {
      res += 90;
   }
   else
   {
      res += 90;
   }
   return res;
}
function moveenemy(i)
{
   var _loc1_ = i;
   var _loc2_ = _global;
   enumber = enemyarray[_loc1_].enumber;
   ename = enemyarray[_loc1_].ename;
   x = enemyarray[_loc1_].x;
   y = enemyarray[_loc1_].y;
   ev = enemyarray[_loc1_].evelocity;
   tx = enemyarray[_loc1_].tx;
   ty = enemyarray[_loc1_].ty;
   xl = tx - x;
   yl = ty - y;
   hlength = Math.sqrt(xl * xl + yl * yl) / (ev + (gamelevel - 1) / 4);
   if(hlength >= 1)
   {
      nx = xl / hlength + x;
      ny = yl / hlength + y;
   }
   else
   {
      nx = tx;
      ny = ty;
   }
   if(enemyarray[_loc1_].warhead)
   {
      tangle = getangle(x,y,tx,ty) + 180;
      _loc2_.myMissleGame[ename + enumber]._rotation = tangle;
   }
   _loc2_.myMissleGame[ename + enumber]._x = nx;
   _loc2_.myMissleGame[ename + enumber]._y = ny;
   enemyarray[_loc1_].x = nx;
   enemyarray[_loc1_].y = ny;
}
function movepmissile(i)
{
   var _loc1_ = i;
   mnumber = pmissilearray[_loc1_].missilenumber;
   x = pmissilearray[_loc1_].x;
   y = pmissilearray[_loc1_].y;
   tx = pmissilearray[_loc1_].tx;
   ty = pmissilearray[_loc1_].ty;
   xl = tx - x;
   yl = ty - y;
   vel = pmissilearray[_loc1_].vel;
   hlength = Math.sqrt(xl * xl + yl * yl) / vel;
   if(hlength >= 1)
   {
      nx = xl / hlength + x;
      ny = yl / hlength + y;
   }
   else
   {
      nx = tx;
      ny = ty;
   }
   _global.myMissleGame["playershot" + mnumber]._x = nx;
   _global.myMissleGame["playershot" + mnumber]._y = ny;
   pmissilearray[_loc1_].x = nx;
   pmissilearray[_loc1_].y = ny;
}
function newLevel()
{
   gamelevel++;
   evelocity += speedUpPerLevel;
   speedBooster += speedUpPerLevel;
   if(gamelevel % 5 == 0)
   {
      if(lpammo < 2)
      {
         if(ldestroyer == 1)
         {
            lpammo++;
         }
      }
      if(rpammo < 2)
      {
         if(rdestroyer == 1)
         {
            rpammo++;
         }
      }
   }
   WaveEnemiesLeft = noEnemies + 10 * gamelevel / 1;
   maxEnemies = Math.floor(maxEnemies + gamelevel / 10);
   if(cargo1 == 1)
   {
      bonus += gamelevel * cargobonus;
   }
   if(cargo2 == 1)
   {
      bonus += gamelevel * cargobonus * 1.5;
   }
   if(cargo3 == 1)
   {
      bonus += gamelevel * cargobonus * 1.5;
   }
   if(cargo4 == 1)
   {
      bonus += gamelevel * cargobonus;
   }
   if(ldestroyer == 1)
   {
      bonus += gamelevel * cargobonus;
      leftPU.gotoAndPlay(2);
   }
   if(rdestroyer == 1)
   {
      bonus += gamelevel * cargobonus;
      rightPU.gotoAndPlay(2);
   }
   reload.start();
   bonus += 2 * gamelevel;
   bonus += 2 * gamelevel;
   if(ldestroyer == 1)
   {
      lammo += 10;
   }
   if(rdestroyer == 1)
   {
      rammo += 10;
   }
   playerscore = changeScore(bonus);
   g_fSendStep("<gamelevel nlevel=\'" + gamelevel + "\'>");
   g_fSendPlayerScore();
   g_fSendTimerState();
}
function PlayerMissile(xtarget, ytarget, origin, mytype)
{
   var _loc1_ = this;
   var _loc2_ = xtarget;
   var _loc3_ = ytarget;
   _loc1_.tx = _loc2_;
   _loc1_.ty = _loc3_;
   _loc1_.missilenumber = missilenumber;
   missilenumber++;
   if(mytype == 0)
   {
      player_shoot.start();
      _loc1_.vel = missilevelocity;
      duplicateMovieClip("yellowmissile","playershot" + _loc1_.missilenumber,16384 + _loc1_.missilenumber);
   }
   else if(mytype == 1)
   {
      _loc1_.vel = missilevelocity * 8;
      duplicateMovieClip("pshot","playershot" + _loc1_.missilenumber,16384 + _loc1_.missilenumber);
   }
   if(origin == "L")
   {
      rightdestroyer.gotoAndStop(2);
      leftdestroyer.gotoAndStop(1);
      setProperty("playershot" + _loc1_.missilenumber, _X, lx);
      setProperty("playershot" + _loc1_.missilenumber, _Y, ly);
      _loc1_.fangle = getangle(_loc2_,_loc3_,lx,ly);
      _loc1_.x = lx;
      _loc1_.y = ly;
   }
   else
   {
      rightdestroyer.gotoAndStop(1);
      leftdestroyer.gotoAndStop(2);
      setProperty("playershot" + _loc1_.missilenumber, _X, rx);
      setProperty("playershot" + _loc1_.missilenumber, _Y, ry);
      _loc1_.fangle = getangle(_loc2_,_loc3_,rx,ry);
      _loc1_.x = rx;
      _loc1_.y = ry;
   }
   _global.myMissleGame["playershot" + _loc1_.missilenumber]._rotation = _loc1_.fangle;
}
function playershoot(origin)
{
   tempmiss = new PlayerMissile(_xmouse,_ymouse,origin,0);
   pmissilearray.push(tempmiss);
}
function phalanx(origin)
{
   if(origin == "L")
   {
      if(lpammo > 0 && !lpfiring)
      {
         lpammo--;
         lpfiring = true;
         phsound();
      }
   }
   else if(origin == "R")
   {
      if(rpammo > 0 && !rpfiring)
      {
         rpammo--;
         rpfiring = true;
         phsound();
      }
   }
}
function phsound()
{
   player_deflect_hit.start();
}
function pmexplode(i)
{
   var _loc1_ = i;
   mnum = pmissilearray[_loc1_].missilenumber;
   tx = pmissilearray[_loc1_].x;
   ty = pmissilearray[_loc1_].y;
   _global.myMissleGame["playershot" + mnum].removeMovieClip();
   tempexp = new Explosion(tx,ty);
   exparray.push(tempexp);
   pmissilearray.splice(_loc1_,1);
}
function specialenemy(i)
{
   var _loc1_ = i;
   ename = enemyarray[_loc1_].ename;
   x = enemyarray[_loc1_].x;
   y = enemyarray[_loc1_].y;
   if(ename == "bomber")
   {
      if(Math.floor(Math.random() * 60) == 2)
      {
         if(x > 1 && x < 600)
         {
            tx = x + (ymaxEnemy - y);
            ty = ymaxEnemy;
            tempbomb = new Enemy(6,x,y,tx,ty,0);
            enemy_fire.start();
            enemyarray.push(tempbomb);
         }
      }
   }
   if(ename == "bomber_right")
   {
      if(Math.floor(Math.random() * 60) == 2)
      {
         if(x > 1 && x < 600)
         {
            tx = x - (ymaxEnemy - y);
            ty = ymaxEnemy;
            tempbomb = new Enemy(6,x,y,tx,ty,0);
            enemy_fire.start();
            enemyarray.push(tempbomb);
         }
      }
   }
   if(ename == "gpbomb")
   {
      tx = enemyarray[_loc1_].tx;
      if(Math.abs(tx - x) < 1)
      {
         tx = x;
      }
      if(tx < x)
      {
         enemyarray[_loc1_].tx = tx + 1;
      }
      else if(tx > x)
      {
         enemyarray[_loc1_].tx = tx - 1;
      }
   }
}
function spliceexplosion(expnum)
{
   var _loc1_ = expnum;
   found = false;
   if(_loc1_ > 1)
   {
      j = 0;
      while(j < exparray.length)
      {
         if(exparray[j].expnum == _loc1_)
         {
            i = j;
            found = true;
         }
         j++;
      }
      if(found)
      {
         exparray.splice(i,1);
      }
   }
}
function testimpacttarget(mx, my, tx, ty, distance)
{
   x = Math.abs(mx - tx);
   y = Math.abs(my - ty);
   if(x > distance)
   {
      return false;
   }
   if(y <= distance)
   {
      return true;
   }
}
pausedPlay = false;
playTime = Math.floor(getTimer());
u_fInitGame();
u_fStartGame();
