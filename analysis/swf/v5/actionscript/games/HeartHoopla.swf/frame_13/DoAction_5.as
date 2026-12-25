function gamePause(flag)
{
   if(flag == true)
   {
      gameOff = true;
      mcTimer.stopTimer();
   }
   else
   {
      gameOff = false;
      mcTimer.startTimer();
   }
}
function removeEndRoundEggs()
{
   pointsPerEgg = one_pnts * current_level * current_level;
   var i = 1;
   while(i <= n_rows)
   {
      var j = 1;
      while(j <= n_columns)
      {
         if(!a[i][j].free)
         {
            eval("_global.myPandaGame.ball" + a[i][j].col + a[i][j].cid).gotoAndPlay(16);
            a[i][j].free = true;
         }
         j++;
      }
      i++;
   }
   if(ready_id != null)
   {
      eval("ball" + ready_col + ready_id).gotoAndPlay(16);
      eval("ball" + next_col + next_id).gotoAndPlay(16);
   }
}
function restart_init(n_l)
{
   current_level = n_l;
   g_fSendStep("<gamelevel nlevel=\'" + current_level + "\' pnts=\'" + pnts + "\' roundRandSeed=\'" + g_numRandomSeed + "\'>");
   mcAvatar.setScore(pnts);
   g_numRandomSeed = numOriginalSeed + current_level;
   g_fSendPlayerScore();
   g_fSendTimerState();
   if(current_level < 9)
   {
      nightShield._alpha = 100 - 12 * current_level + (12 - current_level);
   }
   _global.myPandaGame.f1._visible = false;
   _global.myPandaGame.f2._visible = false;
   _global.myPandaGame.f3._visible = false;
   _global.myPandaGame.f4._visible = false;
   _global.myPandaGame.f5._visible = false;
   GameOv._visible = false;
   id = 5;
   var csh = 0;
   var i = 1;
   while(i < n_rows + 1)
   {
      st[i] = csh;
      if(csh == 0)
      {
         csh = square / 2;
      }
      else
      {
         csh = 0;
      }
      i++;
   }
   max_try = 5;
   cur_try = 0;
   dishFrame = 6;
   feedStand.gotoAndStop(max_try + 1);
   pointsPerEgg = one_pnts * current_level;
   trace("points2");
   var i = 1;
   while(i <= n_rows)
   {
      var j = 1;
      while(j <= n_columns)
      {
         if(!a[i][j].free)
         {
            eval("_global.myPandaGame.ball" + a[i][j].col + a[i][j].cid).gotoAndPlay(16);
            a[i][j].free = true;
         }
         j++;
      }
      i++;
   }
   if(ready_id != null)
   {
      trace("points1");
      eval("ball" + ready_col + ready_id).gotoAndPlay(16);
      eval("ball" + next_col + next_id).gotoAndPlay(16);
   }
   var toprow = 2 + n_l;
   if(toprow >= finalRow - 1)
   {
      toprow = finalRow - 2;
   }
   var i = 1;
   while(i <= toprow)
   {
      var j = 1;
      while(j <= n_columns)
      {
         var cur_crd = getCoord(new Vector2d(j,i));
         _global.myPandaGame.fld.localToGlobal(cur_crd);
         atrib = RandomBall(cur_crd,true);
         a[i][j].col = atrib.x;
         a[i][j].cid = atrib.y;
         eval("ball" + a[i][j].col + a[i][j].cid).gotoAndStop(1);
         a[i][j].sel = false;
         a[i][j].free = false;
         j++;
      }
      i++;
   }
   var next_crd = new Vector2d(_global.myPandaGame.fld._width,_global.myPandaGame.fld._height);
   _global.myPandaGame.fld.localToGlobal(next_crd);
   var atrib = RandomBall(next_crd,false);
   next_col = atrib.x;
   next_id = atrib.y;
   wnd_state = false;
   next_ball_init();
   trace(n_l - Math.floor(n_l / 6));
   colorWall.gotoAndStop(n_l - Math.floor(n_l / 6));
   NextLineSound.start();
}
function moveMouse()
{
   var _loc1_ = _global;
   var _loc2_ = new Vector2d(_loc1_.myPandaGame._xmouse,_loc1_.myPandaGame._ymouse);
   _loc1_.myPandaGame.fld.globalToLocal(_loc2_);
   var _loc3_;
   if(gameOff || (_loc2_.x > _loc1_.myPandaGame.fld._width || _loc2_.y > _loc1_.myPandaGame.fld._height || _loc2_.x < 0 || _loc2_.y < 0))
   {
      trace("GAME IS OFF!!");
      Mouse.show();
   }
   else
   {
      Mouse.hide();
      if(wnd_state || gameover_v)
      {
         Mouse.show();
      }
      else if(state)
      {
         var dir = Normz(Sub(_loc2_,tail));
         _loc1_.myPandaGame.fld.globalToLocal();
         _loc3_ = Math.acos(Scal(new Vector2d(-1,0),dir));
         _loc1_.myPandaGame.arw._rotation = RtoD(_loc3_) - 90;
         _loc1_.myPandaGame.arw.g_b.g_b2.nextBall._rotation = - _loc1_.myPandaGame.arw._rotation;
      }
   }
}
function next_ball_init()
{
   var _loc1_ = _global;
   ready_col = next_col;
   ready_id = next_id;
   arw.g_b.g_b2.nextBall.gotoAndStop(ready_col + 1);
   cur_frm = ready_col + 1;
   setProperty("_global.myPandaGame.ball" + ready_col + ready_id, _X, _loc1_.myPandaGame.arw._x);
   setProperty("_global.myPandaGame.ball" + ready_col + ready_id, _Y, _loc1_.myPandaGame.arw._y);
   var _loc2_ = new Vector2d(_loc1_.myPandaGame.fld._width,_loc1_.myPandaGame.fld._height);
   _loc1_.myPandaGame.fld.localToGlobal(_loc2_);
   var _loc3_ = RandomBall(_loc2_,false);
   next_col = _loc3_.x;
   next_id = _loc3_.y;
   nxtBl.gotoAndStop(7);
   nxtBl.gotoAndStop(next_col);
   state = true;
   state_1 = true;
   bombLoaded = false;
   moveMouse();
}
function enter_frame()
{
   if(_parent == undefined)
   {
      gotoAndStop(15);
   }
   if(wnd_state)
   {
      return undefined;
   }
   if(gameover_v)
   {
      return undefined;
   }
   if(state_1)
   {
      return undefined;
   }
   var cd = new Vector2d(getProperty(rolling.image, _X),getProperty(rolling.image, _Y));
   var i = 0;
   while(i < 2)
   {
      fld.globalToLocal(cd);
      if(testHit(cd) || cd.y < diameter / 2)
      {
         fs = getSquare(cd);
         fc = getCoord(fs);
         _global.myPandaGame.fld.localToGlobal(fc);
         setProperty(rolling.image, _X, fc.x);
         setProperty(rolling.image, _Y, fc.y);
         a[fs.y][fs.x].col = ready_col;
         a[fs.y][fs.x].cid = ready_id;
         a[fs.y][fs.x].sel = false;
         a[fs.y][fs.x].free = false;
         eval("_global.myPandaGame.ball" + a[fs.y][fs.x].col + a[fs.y][fs.x].cid).gotoAndStop(1);
         if(fs.y == 1)
         {
            trace("HIT BACK WALL?");
            nextLevel();
            return undefined;
         }
         if(bombLoaded)
         {
            eval("_global.myPandaGame.ball" + a[fs.y][fs.x].col + a[fs.y][fs.x].cid).gotoAndPlay(16);
            a[fs.y][fs.x].sel = false;
            a[fs.y][fs.x].free = true;
            var i = 0;
            while(i < bombDel_y.length)
            {
               if(st[fs.y] == 0)
               {
                  var xx = fs.x + bombDel_x1[i];
                  var yy = fs.y + bombDel_y[i];
               }
               else
               {
                  var xx = fs.x + bombDel_x2[i];
                  var yy = fs.y + bombDel_y[i];
               }
               if(yy >= 1 && yy <= 14 && xx >= 1 && xx <= 13 && !a[yy][xx].free)
               {
                  pointsPerEgg = one_pnts;
                  trace("points3");
                  bomb.start();
                  eval("_global.myPandaGame.ball" + a[yy][xx].col + a[yy][xx].cid).gotoAndPlay(16);
                  a[yy][xx].sel = false;
                  a[yy][xx].free = true;
               }
               i++;
            }
            var i = 0;
            while(i < bombBorder_y.length)
            {
               if(st[fs.y] == 0)
               {
                  var xx = fs.x + bombBorder_x1[i];
                  var yy = fs.y + bombBorder_y[i];
               }
               else
               {
                  var xx = fs.x + bombBorder_x2[i];
                  var yy = fs.y + bombBorder_y[i];
               }
               if(yy >= 1 && yy <= 14 && xx >= 1 && xx <= 13 && !a[yy][xx].free)
               {
                  brd.push(new Vector2d(xx,yy));
               }
               i++;
            }
            Destroy(null,null,"bomb");
            match_4_or_more.start();
         }
         else if(!Destroy(fs.x,fs.y))
         {
            dishFrame = max_try - cur_try + 1;
            heart_bounce_off_bamboo.start();
            cur_try++;
            if(lastLineTest())
            {
               GameOver();
               return undefined;
            }
            if(cur_try > max_try)
            {
               if(max_try > 1)
               {
                  max_try--;
               }
               else
               {
                  max_try = 0;
               }
               cur_try = 0;
               addLine();
               if(lastLineTest())
               {
                  GameOver();
                  return undefined;
               }
            }
         }
         next_ball_init();
         return undefined;
      }
      if(cd.x < diameter / 2 && rolling.speed.x < 0 || cd.x > _global.myPandaGame.fld._width - diameter / 2 && rolling.speed.x > 0)
      {
         rolling.speed.x = - rolling.speed.x;
         heart_bounce_off_bamboo.start();
      }
      var v = Mul(dt * 0.5,rolling.speed);
      fld.localToGlobal(cd);
      cd.x += v.x;
      cd.y += v.y;
      i++;
   }
   setProperty(rolling.image, _X, cd.x);
   setProperty(rolling.image, _Y, cd.y);
}
function nextLevel()
{
   var _loc1_ = _global;
   complete_level.start();
   state = false;
   _loc1_.myPandaGame.attachMovie("nextLevelWindow","nxtLev",100000);
   _loc1_.myPandaGame.nxtLev._x = 160;
   _loc1_.myPandaGame.nxtLev._y = 125;
   _loc1_.myPandaGame.pnts += current_level * current_level;
   _loc1_.myPandaGame.colorWall.body.play();
   trace("NExT LEVEL");
}
function mouseOnDuwn()
{
   var _loc2_ = _global;
   var _loc1_;
   var _loc3_;
   if(!wnd_state)
   {
      if(!gameover_v)
      {
         if(state)
         {
            _loc1_ = new Vector2d(_loc2_.myPandaGame._xmouse,_loc2_.myPandaGame._ymouse);
            _loc2_.myPandaGame.fld.globalToLocal(_loc1_);
            if(_loc1_.x <= _loc2_.myPandaGame.fld._width)
            {
               if(_loc1_.y <= _loc2_.myPandaGame.fld._height)
               {
                  if(_loc1_.x >= 0)
                  {
                     if(_loc1_.y >= 0)
                     {
                        var dir = Normz(Sub(_loc1_,tail));
                        _loc3_ = Add(new Vector2d(arw._x,arw._y),Mul(65,dir));
                        rolling.speed = Mul(ball_speed,dir);
                        rolling.image = "ball" + ready_col + ready_id;
                        setProperty(rolling.image, _X, _loc3_.x);
                        setProperty(rolling.image, _Y, _loc3_.y);
                        state = false;
                        arw.g_b.gotoAndPlay(1);
                     }
                  }
               }
            }
         }
      }
   }
}
function move_rolling(rl_bl, v)
{
   var _loc1_ = rl_bl;
   var _loc3_ = getProperty(_loc1_.image, _X) + v.x;
   var _loc2_ = getProperty(_loc1_.image, _Y) + v.y;
   setProperty(_loc1_.image, _X, _loc3_);
   setProperty(_loc1_.image, _Y, _loc2_);
}
function getSquare(v)
{
   var _loc1_ = new Vector2d(0,0);
   _loc1_.y = Math.floor(v.y / square) + 1;
   _loc1_.x = Math.floor((v.x - st[_loc1_.y]) / square) + 1;
   if(_loc1_.x == n_columns + 1)
   {
      _loc1_.x = n_columns;
   }
   if(_loc1_.x == 0)
   {
      _loc1_.x = 1;
   }
   return _loc1_;
}
function getCoord(v)
{
   var _loc1_ = v;
   return new Vector2d(square * (_loc1_.x - 1 + 0.5) + st[_loc1_.y],square * (_loc1_.y - 1 + 0.5));
}
function testHit(v)
{
   var _loc3_ = getSquare(v);
   var _loc1_ = new Vector2d();
   _loc1_.x = _loc3_.x;
   _loc1_.y = _loc3_.y - 1;
   var _loc2_;
   if(!a[_loc1_.y][_loc1_.x].free)
   {
      _loc2_ = Sub(getCoord(_loc1_),v);
      if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
      {
         return true;
      }
   }
   _loc1_.x = _loc3_.x;
   _loc1_.y = _loc3_.y + 1;
   if(!a[_loc1_.y][_loc1_.x].free)
   {
      _loc2_ = Sub(getCoord(_loc1_),v);
      if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
      {
         return true;
      }
   }
   _loc1_.x = _loc3_.x - 1;
   _loc1_.y = _loc3_.y;
   if(!a[_loc1_.y][_loc1_.x].free)
   {
      _loc2_ = Sub(getCoord(_loc1_),v);
      if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
      {
         return true;
      }
   }
   _loc1_.x = _loc3_.x + 1;
   _loc1_.y = _loc3_.y;
   if(!a[_loc1_.y][_loc1_.x].free)
   {
      _loc2_ = Sub(getCoord(_loc1_),v);
      if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
      {
         return true;
      }
   }
   if(st[_loc3_.y] == 0)
   {
      _loc1_.x = _loc3_.x - 1;
      _loc1_.y = _loc3_.y - 1;
      if(!a[_loc1_.y][_loc1_.x].free)
      {
         _loc2_ = Sub(getCoord(_loc1_),v);
         if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
         {
            return true;
         }
      }
      _loc1_.x = _loc3_.x - 1;
      _loc1_.y = _loc3_.y + 1;
      if(!a[_loc1_.y][_loc1_.x].free)
      {
         _loc2_ = Sub(getCoord(_loc1_),v);
         if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
         {
            return true;
         }
      }
   }
   else
   {
      _loc1_.x = _loc3_.x + 1;
      _loc1_.y = _loc3_.y - 1;
      if(!a[_loc1_.y][_loc1_.x].free)
      {
         _loc2_ = Sub(getCoord(_loc1_),v);
         if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
         {
            return true;
         }
      }
      _loc1_.x = _loc3_.x + 1;
      _loc1_.y = _loc3_.y + 1;
      if(!a[_loc1_.y][_loc1_.x].free)
      {
         _loc2_ = Sub(getCoord(_loc1_),v);
         if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y < q_diameter)
         {
            return true;
         }
      }
   }
   return false;
}
function Destroy(ax, ay, flg)
{
   if(flg != "bomb")
   {
      formArray(ax,ay,a[ay][ax].col);
      if(toDestr.length < 3)
      {
         var i = 0;
         while(i < toDestr.length)
         {
            a[toDestr[i].y][toDestr[i].x].sel = false;
            i++;
         }
         toDestr.splice(0,toDestr.length);
         brd.splice(0,brd.length);
         return false;
      }
      var i = 0;
      while(i < toDestr.length)
      {
         pointsPerEgg = one_pnts * i;
         trace("points4");
         match_3.start();
         bomb.start();
         eval("ball" + a[toDestr[i].y][toDestr[i].x].col + a[toDestr[i].y][toDestr[i].x].cid).gotoAndPlay(16);
         a[toDestr[i].y][toDestr[i].x].sel = false;
         a[toDestr[i].y][toDestr[i].x].free = true;
         i++;
      }
      toDestr.splice(0,toDestr.length);
   }
   var i = 0;
   while(i < brd.length)
   {
      if(!way1(brd[i]) && !a[brd[i].y][brd[i].x].free)
      {
         formArray(brd[i].x,brd[i].y,-1);
         var j = 0;
         while(j < toDestr.length)
         {
            pointsPerEgg = one_pnts * 5;
            trace("points5");
            myMatch4 = new Sound(sndCont);
            myMatch4.attachSound("match_4_or_more");
            myMatch4.start();
            score_counter.start();
            eval("ball" + a[toDestr[j].y][toDestr[j].x].col + a[toDestr[j].y][toDestr[j].x].cid).gotoAndPlay(16);
            a[toDestr[j].y][toDestr[j].x].sel = false;
            a[toDestr[j].y][toDestr[j].x].free = true;
            j++;
         }
         toDestr.splice(0,toDestr.length);
      }
      i++;
   }
   brd.splice(0,brd.length);
   if(!playSound)
   {
   }
   return true;
}
function formArray(fx, fy, fc)
{
   var _loc1_ = fy;
   var _loc2_ = fx;
   var _loc3_ = fc;
   if(!(a[_loc1_][_loc2_].sel || a[_loc1_][_loc2_].free))
   {
      if(a[_loc1_][_loc2_].col != _loc3_ && _loc3_ != -1)
      {
         brd.push(new Vector2d(_loc2_,_loc1_));
      }
      else
      {
         toDestr.push(new Vector2d(_loc2_,_loc1_));
         a[_loc1_][_loc2_].sel = true;
         formArray(_loc2_,_loc1_ - 1,_loc3_);
         formArray(_loc2_,_loc1_ + 1,_loc3_);
         formArray(_loc2_ - 1,_loc1_,_loc3_);
         formArray(_loc2_ + 1,_loc1_,_loc3_);
         if(st[_loc1_] == 0)
         {
            formArray(_loc2_ - 1,_loc1_ - 1,_loc3_);
            formArray(_loc2_ - 1,_loc1_ + 1,_loc3_);
         }
         else
         {
            formArray(_loc2_ + 1,_loc1_ - 1,_loc3_);
            formArray(_loc2_ + 1,_loc1_ + 1,_loc3_);
         }
      }
   }
}
function addLine()
{
   feedStand.gotoAndStop(1);
   dishFrame = max_try - cur_try + 1;
   sndNextLine.start();
   var i = 1;
   while(i <= n_rows - 1)
   {
      var j = 1;
      while(j <= n_columns)
      {
         if(!a[i][j].free)
         {
            var old_y = getProperty("ball" + a[i][j].col + a[i][j].cid, _Y);
            old_y += square;
            setProperty("ball" + a[i][j].col + a[i][j].cid, _Y, old_y);
         }
         j++;
      }
      i++;
   }
   var i = n_rows;
   while(i >= 2)
   {
      var j = 1;
      while(j <= n_columns)
      {
         a[i][j].col = a[i - 1][j].col;
         a[i][j].cid = a[i - 1][j].cid;
         eval("ball" + a[i][j].col + a[i][j].cid).gotoAndStop(1);
         a[i][j].free = a[i - 1][j].free;
         a[i][j].sel = false;
         j++;
      }
      i--;
   }
   var csh = st[2];
   var i = 1;
   while(i < st.length)
   {
      st[i] = csh;
      if(csh == 0)
      {
         csh = square / 2;
      }
      else
      {
         csh = 0;
      }
      i++;
   }
   var j = 1;
   while(j <= n_columns)
   {
      var cur_crd = getCoord(new Vector2d(j,1));
      _global.myPandaGame.fld.localToGlobal(cur_crd);
      var atrib = RandomBall(cur_crd,true);
      a[1][j].col = atrib.x;
      a[1][j].cid = atrib.y;
      a[1][j].sel = false;
      a[1][j].free = false;
      j++;
   }
}
function GameOver()
{
   complete_level.start();
   mcAvatar.setScore(pnts);
   gamePause(true);
   gameOff = true;
   gameover_v = true;
   feedStand.myDude.stop();
   sndRoller.stop();
   pointsPerEgg = 0;
   var i = 1;
   while(i <= n_rows)
   {
      var j = 1;
      while(j <= n_columns)
      {
         if(!a[i][j].free)
         {
            eval("_global.myPandaGame.ball" + a[i][j].col + a[i][j].cid).removeMovieClip();
            a[i][j].free = true;
         }
         j++;
      }
      i++;
   }
   if(ready_id != null)
   {
      eval("ball" + ready_col + ready_id).removeMovieClip();
      eval("ball" + next_col + next_id).removeMovieClip();
   }
   _parent.setScore(pnts);
   _parent.gameOver(pnts);
   removeMovieClip(arw);
   removeEndRoundEggs();
   removeAllClips();
}
function RandomBall(v, vs)
{
   var k = 1 + g_fGetRandomValue(numColors - 1);
   duplicateMovieClip("_global.myPandaGame.parent_b" + k,"ball" + k + id,16384 + id);
   setProperty("ball" + k + id + ".bk", _X, (Math.random() + 1) * (- diameter) / 2);
   setProperty("ball" + k + id + ".bk", _Y, (Math.random() + 1) * (- diameter) / 2);
   setProperty("ball" + k + id, _X, v.x);
   setProperty("ball" + k + id, _Y, v.y);
   setProperty("ball" + k + id, _visible, vs);
   if(vs)
   {
      eval("ball" + k + id).gotoAndStop(1);
   }
   arr_ball.push("ball" + k + id);
   return new Vector2d(k,id++);
}
function way(v)
{
   var _loc1_ = v;
   if(a[_loc1_.y][_loc1_.x].free)
   {
      return false;
   }
   if(a[_loc1_.y][_loc1_.x].sel)
   {
      return false;
   }
   if(_loc1_.y == 1)
   {
      return true;
   }
   a[_loc1_.y][_loc1_.x].sel = true;
   tmp.push(_loc1_);
   if(way(new Vector2d(_loc1_.x,_loc1_.y - 1)))
   {
      return true;
   }
   if(st[_loc1_.y] == 0)
   {
      if(way(new Vector2d(_loc1_.x - 1,_loc1_.y - 1)))
      {
         return true;
      }
   }
   else if(way(new Vector2d(_loc1_.x + 1,_loc1_.y - 1)))
   {
      return true;
   }
   if(way(new Vector2d(_loc1_.x - 1,_loc1_.y)))
   {
      return true;
   }
   if(way(new Vector2d(_loc1_.x + 1,_loc1_.y)))
   {
      return true;
   }
   if(way(new Vector2d(_loc1_.x,_loc1_.y + 1)))
   {
      return true;
   }
   if(st[_loc1_.y] == 0)
   {
      if(way(new Vector2d(_loc1_.x - 1,_loc1_.y + 1)))
      {
         return true;
      }
   }
   else if(way(new Vector2d(_loc1_.x + 1,_loc1_.y + 1)))
   {
      return true;
   }
   return false;
}
function way1(v)
{
   var _loc2_ = new Boolean();
   _loc2_ = way(v);
   var _loc1_ = 0;
   while(_loc1_ < tmp.length)
   {
      a[tmp[_loc1_].y][tmp[_loc1_].x].sel = false;
      _loc1_ = _loc1_ + 1;
   }
   tmp.splice(0,tmp.length);
   return _loc2_;
}
function gobpres1()
{
   MOWind1.gotoAndStop(2);
   loadVariables(record_table_script_url + "?name=" + MOWind1.name_n + "&score=" + MOWind1.score_n,"_global.myPandaGame.MOWind1");
}
function gobpres2()
{
   gameover_v = false;
   removeMovieClip("MOWind1");
   begin_start();
}
function lastLineTest()
{
   var _loc2_ = 11;
   var _loc1_ = 1;
   while(_loc1_ <= n_columns)
   {
      if(!a[_loc2_][_loc1_].free)
      {
         return true;
      }
      _loc1_ = _loc1_ + 1;
   }
   return false;
}
function Shoot()
{
   throwin.start();
   state_1 = false;
   cur_frm = 1;
   setProperty(rolling.image, _visible, true);
}
function leaveGame()
{
   if(gameover_v)
   {
      return undefined;
   }
   _global.myPandaGame.attachMovie("w_leaveGame","wnd",400000);
   wnd._x = 320;
   wnd._y = 240;
   wnd_state = true;
}
function onYes()
{
   getURL("javascript:self.close()");
}
function onNo()
{
   removeMovieClip(wnd);
   wnd_state = false;
}
function restart_init_tmp()
{
   if(wnd_state)
   {
      return undefined;
   }
   begin_start();
}
function bomba1_press()
{
   if(bb1 || bombLoaded || !state)
   {
      return undefined;
   }
   bomb1.theBomb._visible = false;
   stickShadow1._alpha = 0;
   trace("blow up in your ...face");
   bb1 = true;
   bom_1._visible = false;
   initBomb();
}
function bomba2_press()
{
   if(bb2 || bombLoaded || !state)
   {
      return undefined;
   }
   bomb2.theBomb._visible = false;
   stickShadow2._alpha = 0;
   bb2 = true;
   bom_2._visible = false;
   initBomb();
}
function bomba3_press()
{
   if(bb3 || bombLoaded || !state)
   {
      return undefined;
   }
   bomb3.theBomb._visible = false;
   stickShadow3._alpha = 0;
   bb3 = true;
   bom_3._visible = false;
   initBomb();
}
function doVolumeUp()
{
   soundText = "Sound Off";
   sndPlateClick.setVolume(50);
   sndNewGame.setVolume(100);
   sndWallBounce.setVolume(100);
   sndNextLevel.setVolume(70);
   sndNextLine.setVolume(150);
   sndGameOver.setVolume(100);
   sndRoller.setVolume(40);
   sndPop.setVolume(30);
   sndBomb.setVolume(100);
   sndFire.setVolume(100);
}
function doVolumeDown()
{
   soundText = "Sound On";
   sndPlateClick.setVolume(0);
   sndNewGame.setVolume(0);
   sndWallBounce.setVolume(0);
   sndNextLevel.setVolume(0);
   sndNextLine.setVolume(0);
   sndGameOver.setVolume(0);
   sndRoller.setVolume(0);
   sndPop.setVolume(0);
   sndBomb.setVolume(0);
   sndFire.setVolume(0);
}
function removeAllClips()
{
   i = 0;
   while(i < arr_ball.length)
   {
      removeMovieClip(arr_ball[i]);
      i++;
   }
   removeMovieClip(arw);
}
