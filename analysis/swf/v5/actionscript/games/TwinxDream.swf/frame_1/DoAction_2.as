function chooseGameEndProcedure()
{
   if(tKey == undefined)
   {
      tKey = "sjri5jf85jdor560";
   }
   gameEndSubmitUrl = "http://freeplay.gamedek.com/gameend.aspx";
   if(params == undefined)
   {
      myVariables.load("config.txt");
   }
   else
   {
      decryptParams(params);
      crypto = 2;
   }
}
function t_fLoadGameEnd()
{
   mcResign.removeMovieClip();
   mcGameOver.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   endContainer.createEmptyMovieClip("mcGameEnd",100);
   endContainer.createEmptyMovieClip("mcGameEndBack",99);
   with(endContainer.mcGameEndBack)
   {
      var backColor = 0;
      beginFill(backColor,100);
      lineStyle(1,backColor,100);
      moveTo(0,0);
      lineTo(g_numGameWidth,0);
      lineTo(g_numGameWidth,g_numGameHeight);
      lineTo(0,g_numGameHeight);
      lineTo(0,0);
      endFill();
   }
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   var endUrlArray = new Array();
   endUrlArray = endURL.split(".");
   var subString = endUrlArray[endUrlArray.length - 1];
   if(subString == "aspx" || subString == "html")
   {
      getURL(endURL,"_self");
   }
   else
   {
      endContainer.mcGameEnd.loadMovie(endURL,mcGameEnd);
      endContainer.playAgain = playAgain;
   }
}
function postGameLog()
{
   var _loc1_;
   var _loc2_;
   if(gameLogEnabled == 1)
   {
      _loc1_ = new LoadVars();
      _loc2_ = TEAEncrypt("freeplayid=" + freeplayid + "&gameLog=" + gameLog,tKey);
      _loc1_.params = _loc2_;
      _loc1_.sendAndLoad(gameEndSubmitUrl,result_lv,"POST");
      gameLog = "";
   }
}
function addToLog(myAddition)
{
   if(gameLogEnabled == 1)
   {
      gameLog += myAddition;
   }
}
function trc(theString)
{
   trace(theString + ": " + eval(theString));
}
function TEAEncrypt(src, key)
{
   var _loc2_ = charsToLongs(strToChars(src));
   var k = charsToLongs(strToChars(key));
   var n = _loc2_.length;
   if(n == 0)
   {
      return "";
   }
   if(n == 1)
   {
      _loc2_[n++] = 0;
   }
   var _loc3_ = _loc2_[n - 1];
   var y = _loc2_[0];
   var delta = 2654435769;
   var max32 = 4294967295;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = 0;
   var sum2 = 0;
   var _loc1_;
   while(q-- > 0)
   {
      sum += delta;
      sum >>>= 0;
      e = sum >>> 2 & 3;
      _loc1_ = 0;
      while(_loc1_ < n - 1)
      {
         y = _loc2_[_loc1_ + 1];
         mx = (_loc3_ >>> 5 ^ y << 2) + (y >>> 3 ^ _loc3_ << 4) ^ (sum ^ y) + (k[_loc1_ & 3 ^ e] ^ _loc3_);
         mx >>>= 0;
         _loc2_[_loc1_] += mx;
         _loc2_[_loc1_] >>>= 0;
         _loc3_ = _loc2_[_loc1_];
         _loc1_ = _loc1_ + 1;
      }
      y = _loc2_[0];
      mx = (_loc3_ >>> 5 ^ y << 2) + (y >>> 3 ^ _loc3_ << 4) ^ (sum ^ y) + (k[_loc1_ & 3 ^ e] ^ _loc3_);
      mx >>>= 0;
      _loc2_[n - 1] += mx;
      _loc2_[n - 1] >>>= 0;
      _loc3_ = _loc2_[n - 1];
   }
   return charsToHex(longsToChars(_loc2_));
}
function TEADecrypt(src, key)
{
   var v = charsToLongs(hexToChars(src));
   var k = charsToLongs(strToChars(key));
   var n = v.length;
   if(n == 0)
   {
      return "";
   }
   var _loc2_ = v[n - 1];
   var _loc3_ = v[0];
   var delta = 2654435769;
   var mx;
   var e;
   var q = Math.floor(6 + 52 / n);
   var sum = q * delta;
   var _loc1_;
   var _loc0_;
   while(sum != 0)
   {
      e = sum >>> 2 & 3;
      _loc1_ = n - 1;
      while(_loc1_ > 0)
      {
         _loc2_ = v[_loc1_ - 1];
         mx = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (sum ^ _loc3_) + (k[_loc1_ & 3 ^ e] ^ _loc2_);
         _loc3_ = v[_loc1_] -= mx;
         _loc1_ = _loc1_ - 1;
      }
      _loc2_ = v[n - 1];
      mx = (_loc2_ >>> 5 ^ _loc3_ << 2) + (_loc3_ >>> 3 ^ _loc2_ << 4) ^ (sum ^ _loc3_) + (k[_loc1_ & 3 ^ e] ^ _loc2_);
      _loc3_ = v[0] -= mx;
      sum -= delta;
   }
   return charsToStr(longsToChars(v));
}
function charsToLongs(chars)
{
   var _loc2_ = chars;
   var _loc3_ = new Array(Math.ceil(_loc2_.length / 4));
   var _loc1_ = 0;
   while(_loc1_ < _loc3_.length)
   {
      _loc3_[_loc1_] = _loc2_[_loc1_ * 4] + (_loc2_[_loc1_ * 4 + 1] << 8) + (_loc2_[_loc1_ * 4 + 2] << 16) + (_loc2_[_loc1_ * 4 + 3] << 24);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function longsToChars(longs)
{
   var _loc2_ = longs;
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(_loc2_[_loc1_] & 0xFF,_loc2_[_loc1_] >>> 8 & 0xFF,_loc2_[_loc1_] >>> 16 & 0xFF,_loc2_[_loc1_] >>> 24 & 0xFF);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function charsToHex(chars)
{
   var _loc2_ = chars;
   var result = new String("");
   var _loc3_ = new Array("0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      result += _loc3_[_loc2_[_loc1_] >> 4] + _loc3_[_loc2_[_loc1_] & 0x0F];
      _loc1_ = _loc1_ + 1;
   }
   return result;
}
function hexToChars(hex)
{
   var _loc2_ = hex;
   var _loc3_ = new Array();
   var _loc1_ = _loc2_.substr(0,2) != "0x" ? 0 : 2;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(parseInt(_loc2_.substr(_loc1_,2),16));
      _loc1_ += 2;
   }
   return _loc3_;
}
function charsToStr(chars)
{
   var _loc2_ = chars;
   var _loc3_ = new String("");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_ += String.fromCharCode(_loc2_[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function strToChars(str)
{
   var _loc2_ = str;
   var _loc3_ = new Array();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc3_.push(_loc2_.charCodeAt(_loc1_));
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
function decryptParams(myParams)
{
   decPar = TEADecrypt(myParams,tKey);
   arrayOfVars = new Array();
   arrayOfVars = decPar.split("&");
   count = 0;
   while(count < arrayOfVars.length)
   {
      varHolder = new Array();
      varHolder = arrayOfVars[count].split("=");
      set(varHolder[0],varHolder[1]);
      count++;
   }
}
function initStartVars()
{
   timerQ = 10;
   myT_arr = new Array();
   crd = new Vector2d(0,0);
   crdA = new Vector2d(0,0);
   testText.text += "\ninit" + tmID;
   timeStep = 0.1;
   stepCounter = 0.4;
   dt_n = 1;
   dt = dt_n;
   interv = 500;
   shipSpeed = 5;
   bullASpeedShip = 18;
   bullASpeedMonster = 3.5;
   SpeedAMonsters = 0.3;
   monsterShootRand = 0.0005;
   num_level = 0;
   level = 0;
   dl_x = 48;
   dl_y = 53;
   stepX = 8;
   stepY = 15;
}
function Vector2d(ax, ay)
{
   this.x = ax;
   this.y = ay;
}
function Add(v1, v2)
{
   return new Vector2d(v1.x + v2.x,v1.y + v2.y);
}
function Sub(v1, v2)
{
   return new Vector2d(v1.x - v2.x,v1.y - v2.y);
}
function Nrm(v)
{
   var _loc1_ = v;
   return Math.sqrt(_loc1_.x * _loc1_.x + _loc1_.y * _loc1_.y);
}
function Normz(v)
{
   var _loc1_ = v;
   return new Vector2d(_loc1_.x / Nrm(_loc1_),_loc1_.y / Nrm(_loc1_));
}
function Mul(num, v)
{
   return new Vector2d(num * v.x,num * v.y);
}
function Scal(v1, v2)
{
   return v1.x * v2.x + v1.y * v2.y;
}
function RtoD(x)
{
   return x * 180 / 3.141593;
}
function DtoR(x)
{
   return x * 3.141593 / 180;
}
function drawTime()
{
   var _loc3_ = _global;
   if(_parent == undefined)
   {
      this.gotoAndStop(5);
      remove_mc();
   }
   var _loc2_;
   var _loc1_;
   if(!pauseF)
   {
      if(blnPlayTimer)
      {
         myTimer();
         currentDate = new Date();
         var _loc3 = currentDate.getTime() - firstDate + fDate;
         delete fDate;
         if(_loc3 <= _loc3_.myPrettyPonyGame.scoreTime)
         {
            _loc2_ = String(Math.floor((_loc3_.myPrettyPonyGame.scoreTime - _loc3) / 1000) % 60);
            _loc1_ = String(Math.floor((_loc3_.myPrettyPonyGame.scoreTime - _loc3) / 60000) % 60);
            gl_minutes = Number(_loc1_);
            gl_secundes = Number(_loc2_);
            if(Number(_loc1_) < 10)
            {
               _loc1_ = "0" + _loc1_;
            }
            if(Number(_loc2_) < 10)
            {
               _loc2_ = "0" + _loc2_;
            }
            _loc3_.myPrettyPonyGame.Inter.txtUserTimer = _loc1_ + ":" + _loc2_;
         }
         else
         {
            _loc3_.myPrettyPonyGame.ProcessLogout();
         }
         delete currentDate;
         false;
      }
   }
}
function restart(n)
{
   i = 0;
   while(i < bulletDepth)
   {
      eval("mBullet" + bulletDepth).removeMovieClip();
      i++;
   }
   attachMovie("msg2","msg",500000);
   msg._x = 300;
   msg._y = 180;
   msg.gotoAndPlay(2);
   testText.text += "\n" + n;
   playerRegenerate.start();
   interv = 300 - 10 * n;
   monsterShootRand += 0.02;
   bullASpeedMonster += 0.5;
   num_level++;
   bln_fire = false;
   tottal = (height_a + height_b + height_c) * width;
   if(shipSpeed != 15)
   {
      shipSpeed++;
   }
   else
   {
      shipSpeed = 15;
   }
   var jpgCout = random(8) + 2;
   mcBackGround.gotoAndStop(jpgCout);
   delete jpgCout;
   if(blnPlayTimer)
   {
      points += gl_minutes * 4;
      if(gl_secundes > 30)
      {
         points += 2;
      }
      _global.myPrettyPonyGame.scoreTime -= 20000;
   }
   _global.myPrettyPonyGame.blnPlayTimer = true;
   beginDate = new Date();
   _global.myPrettyPonyGame.firstDate = beginDate.getTime();
   delete beginDate;
   leftSide = 0;
   rightSide = width - 1;
   level = n;
   dt = dt_n;
   gameOver_w._x = -200;
   gameOver_w._y = -200;
   ship._visible = true;
   protectionFail = false;
   ship.sphera.play();
   ship.gotoAndStop(1);
   matrix = new Array(width);
   monsterCounter = new Array(width);
   startPosition = new Vector2d((800 - width * dl_x - nSteps * stepX) / 2,110);
   if(num_level < 1)
   {
      crd.x = 5000;
      crd.y = 5000;
   }
   else
   {
      crd.x = startPosition.x;
      crd.y = startPosition.y;
   }
   var i = 0;
   while(i < width)
   {
      var j = 0;
      while(j < height_a)
      {
         eval("dm1.m" + i * 100 + j).removeMovieClip();
         dm1.attachMovie("monster0","m" + i * 100 + j,depth++);
         var v = getCrd(new Vector2d(i,j));
         eval("dm1.m" + i * 100 + j)._x = v.x;
         eval("dm1.m" + i * 100 + j)._y = v.y - 10;
         alien.push(eval("dm1.m" + i * 100 + j));
         matrix[i][j] = "full";
         if(num_level <= 1)
         {
            eval("dm1.m" + i * 100 + j)._visible = false;
         }
         else
         {
            eval("dm1.m" + i * 100 + j)._visible = true;
         }
         eval("dm1.m" + i * 100 + j).gotoAndStop(15);
         eval("dm1.m" + i * 100 + j).b.gotoAndStop(1);
         j++;
      }
      var j = height_a;
      while(j < height_a + height_b)
      {
         eval("dm1.m" + i * 100 + j).removeMovieClip();
         dm1.attachMovie("monster1","m" + i * 100 + j,depth++);
         var v = getCrd(new Vector2d(i,j));
         eval("dm1.m" + i * 100 + j)._x = v.x;
         eval("dm1.m" + i * 100 + j)._y = v.y - 10;
         alien.push(eval("dm1.m" + i * 100 + j));
         matrix[i][j] = "full";
         if(num_level <= 1)
         {
            eval("dm1.m" + i * 100 + j)._visible = false;
         }
         else
         {
            eval("dm1.m" + i * 100 + j)._visible = true;
         }
         eval("dm1.m" + i * 100 + j).gotoAndStop(15);
         eval("dm1.m" + i * 100 + j).b.gotoAndStop(1);
         j++;
      }
      var j = height_a + height_b;
      while(j < height_a + height_b + height_c)
      {
         eval("dm1.m" + i * 100 + j).removeMovieClip();
         dm1.attachMovie("monster2","m" + i * 100 + j,depth++);
         var v = getCrd(new Vector2d(i,j));
         eval("dm1.m" + i * 100 + j)._x = v.x;
         eval("dm1.m" + i * 100 + j)._y = v.y - 10;
         alien.push(eval("dm1.m" + i * 100 + j));
         matrix[i][j] = "full";
         if(num_level <= 1)
         {
            eval("dm1.m" + i * 100 + j)._visible = false;
         }
         else
         {
            eval("dm1.m" + i * 100 + j)._visible = true;
         }
         eval("dm1.m" + i * 100 + j).gotoAndStop(15);
         eval("dm1.m" + i * 100 + j).b.gotoAndStop(1);
         j++;
      }
      i++;
   }
   sinhronize_1();
   var i = 0;
   while(i < bulletsM.length)
   {
      unloadMovie(bulletsM[i].name);
      bulletsM.splice(i,1);
      i--;
      i++;
   }
   var i = 0;
   while(i < bulletsA.length)
   {
      unloadMovie(bulletsA[i].name);
      bulletsA.splice(i,1);
      i--;
      i++;
   }
   shoot = false;
   _clearInterval(tD1);
   tD1 = _setInterval(sideways,(interv - n * 3) * dt);
   right = true;
   stepCounter = 0;
   setLives();
   monstersKilled = 0;
   var i = 0;
   while(i < monsterCounter.length)
   {
      monsterCounter[i] = height_a + height_b + height_c;
      i++;
   }
   var i = 0;
   while(i < monsterCounter_1.length)
   {
      monsterCounter_1[i] = width;
      i++;
   }
   STOP = false;
   fighter_die = false;
   ship.gotoAndStop(1);
}
function getCrd(v)
{
   return new Vector2d((v.x + 0.5) * dl_x,(v.y + 0.5) * dl_y);
}
function getSqare(v)
{
   return new Vector2d(Math.floor(v.x / dl_x),Math.floor(v.y / dl_y));
}
function synhronize_1()
{
   dm1._x = crd.x;
   dm1._y = crd.y;
}
function synhronize_2()
{
   ship._x = shipCrd.x;
   ship._y = shipCrd.y;
}
function synhronize_3()
{
   var i = 0;
   while(i < bulletsA.length)
   {
      eval(bulletsA[i].name)._x = bulletsA[i].crd.x;
      eval(bulletsA[i].name)._y = bulletsA[i].crd.y;
      i++;
   }
   var i = 0;
   while(i < bulletsM.length)
   {
      eval(bulletsM[i].name)._x = bulletsM[i].crd.x;
      eval(bulletsM[i].name)._y = bulletsM[i].crd.y;
      i++;
   }
}
function synhronize_4()
{
}
function sideways()
{
   if(STOP)
   {
      return undefined;
   }
   if(!down)
   {
      if(right)
      {
         crd.x += stepX;
         var v = new Vector2d(rightSide,0);
         v = getCrd(v);
         dm1.localToGlobal(v);
         if(v.x > 800 - buffer - dl_x / 2)
         {
            right = !right;
            down = true;
         }
      }
      else
      {
         crd.x -= stepX;
         var v = new Vector2d(leftSide,0);
         v = getCrd(v);
         dm1.localToGlobal(v);
         if(v.x < buffer + dl_x / 2)
         {
            right = !right;
            down = true;
         }
         var i = monsterCounter_1.length;
         while(i >= 0)
         {
            if(monsterCounter_1[i] > 20)
            {
               var v = getCrd(new Vector2d(0,i));
               dm1.localToGlobal(v);
               if(v.y > shipCrd.y - 20)
               {
                  _parent.setScore(points);
                  _parent.gameOver(points);
                  return undefined;
               }
               break;
            }
            i--;
         }
      }
   }
   else
   {
      crd.y += stepY;
      trace("dm1 y  :" + dm1._y + "dm1 x :" + dm1._x + " dm1 height" + dm1._height);
      if(crd.y + dm1._height > 560)
      {
         gamePause(true);
         _parent.setScore(points);
         _parent.gameOver(points);
      }
      _clearInterval(tD1);
      if(dt > 0.05 + timeStep + level * 0.02)
      {
         dt -= timeStep + level * 0.02;
         interv -= 5 * numLevel;
      }
      else
      {
         dt = 0.05;
      }
      tD1 = _setInterval(sideways,(interv - n * 3) * dt);
      down = false;
   }
   var i = 0;
   while(i < width)
   {
      var j = height_a + height_b + height_c - 1;
      while(j > 0)
      {
         if(eval("dm1.m" + i * 100 + j)._visible)
         {
            break;
         }
         j--;
      }
      if(j > 0)
      {
         r = 1 + num_level / 100;
         if(num_level == 1)
         {
            r = 1;
         }
         if(num_level > 3)
         {
            r = 1 + num_level / 50;
         }
         if(Math.random() > r - monsterShootRand && !fighter_die)
         {
            var obj = new Object();
            var v = new Vector2d(dm1["m" + i * 100 + j].b._x,dm1["m" + i * 100 + j].b._y);
            dm1["m" + i * 100 + j].localToGlobal(v);
            obj.name = "mBullet" + bulletDepth;
            obj.crd = new Vector2d(v.x,v.y + 20);
            _global.myPrettyPonyGame.attachMovie("grMonsterShoot","mBullet" + bulletDepth,bulletDepth);
            if(j == 4)
            {
               eval("mBullet" + bulletDepth).gotoAndStop(2);
            }
            else if(j == 3 || j == 2)
            {
               eval("mBullet" + bulletDepth).gotoAndStop(1);
            }
            else if(j == 1)
            {
               eval("mBullet" + bulletDepth).gotoAndStop(3);
            }
            bulletsM.push(obj);
            bulletDepth++;
            delete obj;
            delete v;
         }
      }
      i++;
   }
}
function fire()
{
   if(bulletsA.length < num_shot)
   {
      total_shot++;
      addToLog("Shot: " + total_shot + " CurrentScore: " + points + "\n");
      numOfBull++;
      fire_fighter_s.start();
      var _loc1 = new Object();
      var _loc2 = new Vector2d(shipCrd.x,shipCrd.y - 13);
      _loc1.name = "bulletA" + numOfBull;
      _loc1.crd = new Vector2d(_loc2.x,_loc2.y + 20);
      _global.myPrettyPonyGame.attachMovie("grFighterShoot","bulletA" + numOfBull,bulletDepth);
      ship.sphera.pandaShip.panda.gotoAndPlay(2);
      eval("bulletA" + numOfBull)._alpha = 0;
      bulletsA.push(_loc1);
      bulletDepth++;
      shoot = true;
      blnFire = true;
      bln_fire = false;
   }
}
function bullets()
{
   if(STOP)
   {
      return undefined;
   }
   if(bulletsA.length == 0)
   {
      blnFire = false;
   }
   if(blnFire == true)
   {
      var bb = 0;
      while(bb < bulletsA.length)
      {
         var crdA = new Vector2d(bulletsA[bb].crd.x,bulletsA[bb].crd.y);
         var name_1 = bulletsA[bb].name;
         crdA.y -= bullASpeedShip;
         var v = new Vector2d(crdA.x,crdA.y);
         dm1.globalToLocal(v);
         var i = 0;
         while(i < width)
         {
            var j = 0;
            while(j < height_a + height_b + height_c)
            {
               if(matrix[i][j] != "empty")
               {
                  if(eval("dm1.m" + i * 100 + j).hitTest(crdA.x,crdA.y) && eval("dm1.m" + i * 100 + j)._visible && dm1["m" + i * 100 + j].b._currentframe == 1)
                  {
                     dm1["m" + i * 100 + j].gotoAndStop(dm1["m" + i * 100 + j]._currentframe);
                     dm1["m" + i * 100 + j].b.gotoAndStop(2);
                     matrix[i][j] = "empty";
                     crdA.x = -100;
                     crdA.y = -100;
                     dead_alien_s.start();
                     shoot = false;
                     if(j == 4)
                     {
                        addScore(10);
                        sc = true;
                     }
                     if(j == 3 || j == 2)
                     {
                        addScore(20);
                        sc = true;
                     }
                     if(j == 1 || j == 0)
                     {
                        addScore(30);
                        sc = true;
                     }
                     popal_shot++;
                     monstersKilled++;
                     monsterCounter[i]--;
                     monsterCounter_1[j]--;
                     var k = 0;
                     while(k < monsterCounter.length)
                     {
                        if(monsterCounter[k] > 0)
                        {
                           leftSide = k;
                           break;
                        }
                        k++;
                     }
                     var k = monsterCounter.length - 1;
                     while(k >= 0)
                     {
                        if(monsterCounter[k] > 0)
                        {
                           rightSide = k;
                           break;
                        }
                        k--;
                     }
                     if(monstersKilled == tottal)
                     {
                        interv += 50;
                        if(num_level >= 3)
                        {
                        }
                        restart(level + 1);
                     }
                     break;
                  }
               }
               j++;
            }
            i++;
         }
         if(crdA.y < 2)
         {
            unloadMovie(name_1);
            bulletsA.splice(bb,1);
            bb--;
            if(sc != true)
            {
               addScore(-5);
            }
            sc = false;
            itogo();
            break;
         }
         bulletsA[bb].crd.x = crdA.x;
         bulletsA[bb].crd.y = crdA.y;
         bb++;
      }
   }
   var i = 0;
   while(i < bulletsM.length)
   {
      bulletsM[i].crd.y += bullASpeedMonster;
      if(bulletsM[i].crd.y > 600)
      {
         unloadMovie(bulletsM[i].name);
         bulletsM.splice(i,1);
         i--;
         break;
      }
      if(ship.hitTest(bulletsM[i].crd.x,bulletsM[i].crd.y,true) && protectionFail)
      {
         unloadMovie(bulletsM[i].name);
         bulletsM.splice(i,1);
         minusLife();
         break;
      }
      i++;
   }
   var i = 0;
   while(i < width)
   {
      var j = height_a + height_b + height_c - 1;
      while(j > 0)
      {
         if(dm1["m" + i * 100 + j]._currentframe != 15)
         {
            if(ship.hitTest(dm1["m" + i * 100 + j].b) && !fighter_die && dm1["m" + i * 100 + j].b._currentframe == 1 && protectionFail)
            {
               minusLife();
               break;
            }
         }
         j--;
      }
      i++;
   }
   if(bulletsA.length == 0)
   {
      itogo();
   }
}
function itogo()
{
   if(checkR != true)
   {
      num_proc = 100;
      checkR = true;
   }
   else
   {
      num_proc = popal_shot * 100 / total_shot;
   }
   if(num_proc > 90)
   {
      num_shot = 5;
   }
   else if(num_proc > 80 && num_proc <= 90)
   {
      num_shot = 4;
   }
   else if(num_proc > 70 && num_proc <= 80)
   {
      num_shot = 3;
   }
   else if(num_proc > 30 && num_proc <= 70)
   {
      num_shot = 2;
   }
   else if(num_proc < 30)
   {
      num_shot = 1;
   }
   i = 1;
   while(i < 6)
   {
      inter["r_" + i]._visible = false;
      i++;
   }
   i = 1;
   while(i < num_shot + 1)
   {
      inter["r_" + i]._visible = true;
      i++;
   }
}
function showUFO()
{
   if(STOP)
   {
      return undefined;
   }
}
function ufoMove()
{
   if(STOP)
   {
      return undefined;
   }
}
function ufoDown()
{
}
function ufoDie()
{
}
function minusLife()
{
   lives--;
   setLives();
   protectionFail = false;
   ship.gotoAndStop(2);
   babah_s.start();
   fighter_die = true;
}
function setLives()
{
   if(lives == 2)
   {
      mcLife3._alpha = 0;
   }
   else if(lives == 1)
   {
      mcLife2._alpha = 0;
   }
   else if(lives == 0)
   {
      mcLife1._alpha = 0;
   }
   else if(Lives > 2)
   {
      mcLife1._alpha = 100;
      mcLife2._alpha = 100;
      mcLife3._alpha = 100;
   }
   _global.myPrettyPonyGame.mcLife.f.myLives.text = "x " + lives;
   var i = 1;
   while(i <= lives)
   {
      i++;
   }
   var j = i;
   while(j <= 6)
   {
      eval("mcLife.lf" + j)._visible = false;
      j++;
   }
}
function gameOver()
{
   gamePause(true);
   g_blnGameOver = true;
   Mouse.show();
   _parent.setScore(points);
   _parent.gameOver(points);
   STOP = true;
}
function fighterRecovery()
{
   if(lives == 0)
   {
      myText.text = "I DIED";
      GameOver();
      return undefined;
   }
   fighter_die = false;
   ship.gotoAndStop(1);
}
function _setInterval(a_proc, a_time)
{
   var _loc3_ = a_time;
   if(num_level == 0 || num_level == undefined)
   {
      _loc3_ = Math.floor(_loc3_ / 1);
   }
   else
   {
      _loc3_ = Math.floor(_loc3_ / num_level);
   }
   var _loc1_ = 0;
   while(_loc1_ < myT_arr.length)
   {
      if(myT_arr == undefined)
      {
         break;
      }
      _loc1_ = _loc1_ + 1;
   }
   var _loc2_ = new Object();
   _loc2_.proc = a_proc;
   _loc2_.interval = _loc3_;
   _loc2_.counter = _loc3_;
   myT_arr[_loc1_] = _loc2_;
   false;
   return _loc1_;
}
function _clearInterval(n)
{
   myT_arr[n] = undefined;
}
function myTimer()
{
   var _loc1_;
   if(!pauseF)
   {
      _loc1_ = 0;
      while(_loc1_ < myT_arr.length)
      {
         if(myT_arr[_loc1_] != undefined)
         {
            myT_arr[_loc1_].counter -= timerQ;
            if(myT_arr[_loc1_].counter <= 0)
            {
               myT_arr[_loc1_].proc();
               myT_arr[_loc1_].counter = myT_arr[_loc1_].interval;
            }
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
function addLife()
{
   if(lives == 3)
   {
      lives = 3;
   }
   else
   {
      lives++;
   }
   setLives();
}
function addScore(n)
{
   points += n;
   if(points < 0)
   {
      points = 0;
   }
   add_l += n;
}
function remove_mc()
{
   i = 0;
   while(i <= alien.length)
   {
      unloadMovie(alein[i]);
      i++;
   }
   unloadMovie(mBullet);
   i = 0;
   while(i <= alien.length)
   {
      unloadMovie("bulletA" + i);
      i++;
   }
}
function restartGame()
{
   if(gameOver_w._visible)
   {
      Mouse.show();
      mcQuitDialog._visible = false;
      _global.myPrettyPonyGame.gameOver_w.removeMovieClip();
      points = 0;
      lives = 3;
      gotoAndStop(2);
   }
}
function removeAllClips()
{
   var i = 0;
   while(i < width)
   {
      var j = 0;
      while(j < height_a)
      {
         unloadMovie(eval("dm1.m" + i * 100 + j));
         j++;
      }
      var j = height_a;
      while(j < height_a + height_b)
      {
         unloadMovie(eval("dm1.m" + i * 100 + j));
         j++;
      }
      var j = height_a + height_b;
      while(j < height_a + height_b + height_c)
      {
         unloadMovie(eval("dm1.m" + i * 100 + j));
         j++;
      }
      i++;
   }
   var i = 0;
   while(i < bulletsM.length)
   {
      unloadMovie(bulletsM[i].name);
      i++;
   }
   var i = 0;
   while(i < bulletsA.length)
   {
      unloadMovie(bulletsA[i].name);
      i++;
   }
   _global.myPrettyPonyGame.ufo.removeMovieClip();
   _global.myPrettyPonyGame.ship.removeMovieClip();
   _global.myPrettyPonyGame.mcLife.removeMovieClip();
}
function myFire()
{
   if(mc_t._currentframe == 3)
   {
      mc_t.gotoAndPlay(1);
      cnt_dwn++;
      bln_fire = true;
      fire();
   }
}
_global.myPrettyPonyGame = this;
_parent.gameStart();
_quality = "BEST";
_global.myPrettyPonyGame.menu.hide();
fscommand("showmenu","false");
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
TextField.prototype.tabEnabled = false;
var crypto = 0;
var gameLog = "";
myVariables = new LoadVars();
myVariables.onLoad = function(success)
{
   if(success)
   {
      crypto = 1;
      _root.decryptParams(this.params);
   }
   else
   {
      crypto = 0;
   }
};
_root.xmlGameEnd = new XML();
_root.xmlGameEnd.onLoad = function(success)
{
   var _loc1_ = _root;
   if(success)
   {
      _loc1_.decryptParams(this.firstChild.firstChild.nodeValue);
      _loc1_.endURL = _loc1_.gameEndUrl;
      _loc1_.t_fLoadGameEnd();
      delete this.onLoad;
   }
};
var result_lv = new LoadVars();
result_lv.onLoad = function(success)
{
   if(success)
   {
      trace("whatAmI" + this);
   }
   else
   {
      trace("Error receiving from server.");
   }
};
spaceisDown = false;
stop();
var scoreTime = 180000;
var soundControl = true;
var points = 0;
keyEvent = new Object();
Key.addListener(keyEvent);
keyEvent.onKeyDown = function()
{
   var _loc1_ = _global.myPrettyPonyGame;
   var _loc2_ = Key.getCode();
   switch(_loc2_)
   {
      case 82:
         if(STOP)
         {
            restartGame();
         }
         break;
      case 78:
         if(STOP)
         {
            if(mcQuitDialog._visible)
            {
               mcQuitDialog._visible = false;
               _loc1_.STOP = false;
            }
            ship._visible = true;
         }
         break;
      case 13:
         if(_loc1_._currentframe == 2)
         {
            _loc1_.play();
            mcQuitDialog._visible = false;
            gameOver_w._visible = false;
         }
      default:
         return;
   }
};
keyEvent.onKeyUp = function()
{
   eval("bulletA" + numOfBull)._alpha = 100;
};
