function init(obj)
{
   trace("ispaused = " + ispaused + " gamePaused_bln =  " + gamePaused_bln);
   nextTime = getTimer();
   score_mc = attachMovie("score_mc","score_mc",depth0 + 3);
   score_mc.score_text = score;
   score_mc._x = 105;
   score_mc._y = 6;
   gamestate = gamest;
   bat_mc = attachMovie("bat_mc","bat_mc",depth0 + 1);
   bat_mc._y = myBottom - 13;
   bat_mc._x = _root._width / 2;
   ballArray[0] = attachMovie("ball_mc","ball0_mc",depth5);
   ballArray[0]._y = bat_mc._y - ballArray[0]._height / 2;
   ballArray[0]._x = bat_mc._x;
   ballArray[0].H = 10;
   ballArray[0].velX = 0;
   ballArray[0].velY = 0;
   ballArray[0].attach = 0;
   aura_mc = attachMovie("aura_mc","aura_mc",depth5 + 10);
   aura_mc._y = ballArray[0]._y;
   aura_mc._x = ballArray[0]._x;
   aura_mc._alpha = 0;
   numBonus = 0;
   rBall = ballArray[0]._width / 2;
   _root.onEnterFrame = moveBall;
   bat_mc.onEnterFrame = batMove;
   playerServe_bln = true;
   Key.addListener(_root);
   this.onKeyDown = servePause;
   this.onKeyDown = serveSpace;
   this.onMouseDown = serveMouse;
   baseSpeed = 13 + (lvl_num / 2 + 1);
   speed = baseSpeed;
   bonSpeed = 15;
   bonLowSpeed = 5;
   batSpeed = 20;
   speedBonus = 4;
   bg_mc = attachMovie("bg_mc","bg_mc",depth0);
   bg_mc._x = 0;
   bg_mc._y = 0;
   showBalls();
   polyarity = 1;
   t1 = 0;
   trace("txtNextLevel = " + txtNextLevel + " txtVictory = " + txtVictory);
   numLevelText_mc = attachMovie("numLevelText_mc","numLevelText_mc",depth6 + 3);
   numLevelText_mc._y = 200;
   numLevelText_mc._x = 290;
   numLevelText_mc.txtLevel.text = String(txtNextLevel);
   numLevelText_mc.varNumLevel = lvl_num + 1;
}
function startGame()
{
   gamestate = menust;
   score_mc.removeMovieClip();
   bat_mc.removeMovieClip();
   bg_mc.removeMovieClip();
   var _loc3_ = balls - 1;
   while(_loc3_ >= 0)
   {
      ballArray[_loc3_].removeMovieClip();
      ballArray[_loc3_] = undefined;
      _loc3_ = _loc3_ - 1;
   }
   ball_mc = ballArray[0];
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < yy)
   {
      _loc1_ = 0;
      while(_loc1_ < xx)
      {
         arr_brick[_loc2_][_loc1_].removeMovieClip();
         arr_brick[_loc2_][_loc1_] = null;
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   kolBlock = 0;
   loadXml();
}
function moveBall()
{
   var _loc9_;
   var _loc8_;
   var _loc4_;
   var _loc6_;
   var _loc5_;
   var _loc7_;
   var _loc2_;
   var _loc3_;
   if(!ispaused)
   {
      b = balls - 1;
      while(b >= 0)
      {
         t1 = 0;
         _loc9_ = 0;
         ball_mc = ballArray[b];
         if(gamestate == gamest && !playerServe)
         {
            score_mc.score_text = score;
            if(ball_mc.velX > 0)
            {
               aura_mc._x = ball_mc._x;
            }
            else
            {
               aura_mc._x = ball_mc._x;
            }
            if(ball_mc.velY > 0)
            {
               aura_mc._y = ball_mc._y;
            }
            else
            {
               aura_mc._y = ball_mc._y;
            }
            if(q > 4)
            {
               q = 0;
            }
            if(!playerServe_bln)
            {
               aura_mc._alpha = 70;
               arr_aura[q] = aura_mc.duplicateMovieClip("aura" + q + "_mc",depth5 + 11 + q);
               arr_aura[q]._alpha = 100 / (5 - q + 1);
               q++;
               ball_mc._x += ball_mc.velX;
               ball_mc._y += ball_mc.velY;
            }
            else
            {
               aura_mc._alpha = 0;
               _loc8_ = 0;
               while(_loc8_ < 5)
               {
                  arr_aura[_loc8_].removeMovieClip();
                  _loc8_ = _loc8_ + 1;
               }
            }
            nextBX = ball_mc._x + ball_mc.velX;
            nextBY = ball_mc._y + ball_mc.velY;
            bX = Math.ceil(Math.round(ball_mc._x - brickXX) / brickWidth) - 1;
            bY = Math.ceil(Math.round(ball_mc._y - brickYY) / brickHeight) - 1;
            b_X = Math.ceil(Math.round(ball_mc._x + ball_mc.velX - brickXX) / brickWidth) - 1;
            b_Y = Math.ceil(Math.round(ball_mc._y + ball_mc.velY - brickYY) / brickHeight) - 1;
            _loc4_ = 0;
            _loc6_ = 0;
            _loc5_ = 0;
            _loc7_ = 0;
            _loc2_ = 0;
            _loc3_ = 0;
            if(ball_mc.velX > 0)
            {
               if(bX != b_X)
               {
                  _loc4_ = b_X * brickWidth + brickXX;
                  _loc7_ = ball_mc.velY / ball_mc.velX * (_loc4_ - ball_mc._x) + ball_mc._y;
               }
            }
            else if(bX != b_X)
            {
               _loc4_ = bX * brickWidth + brickXX;
               _loc7_ = ball_mc.velY / ball_mc.velX * (_loc4_ - ball_mc._x) + ball_mc._y;
            }
            if(ball_mc.velY > 0)
            {
               if(bY != b_Y)
               {
                  _loc5_ = b_Y * brickHeight + brickYY;
                  _loc6_ = ball_mc.velX / ball_mc.velY * (_loc5_ - ball_mc._y) + ball_mc._x;
               }
            }
            else if(bY != b_Y)
            {
               _loc5_ = bY * brickHeight + brickYY;
               _loc6_ = ball_mc.velX / ball_mc.velY * (_loc5_ - ball_mc._y) + ball_mc._x;
            }
            if(_loc4_ != 0 && _loc5_ != 0)
            {
               if(Math.abs(_loc4_ - ball_mc._x) > Math.abs(_loc6_ - ball_mc._x))
               {
                  _loc2_ = Math.ceil(Math.round(_loc6_ - brickXX) / brickWidth) - 1;
                  _loc3_ = Math.ceil(Math.round(_loc5_ - brickYY) / brickHeight) - 1;
                  nextBX = _loc6_;
                  nextBY = _loc5_;
                  if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,1) == 0)
                  {
                     _loc2_ = Math.ceil(Math.round(_loc4_ - brickXX) / brickWidth) - 1;
                     _loc3_ = Math.ceil(Math.round(_loc7_ - brickYY) / brickHeight) - 1;
                     nextBX = _loc4_;
                     nextBY = _loc7_;
                     if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,2) == 0)
                     {
                        _loc2_ = Math.ceil(Math.round(ball_mc._x + ball_mc.velX - brickXX) / brickWidth) - 1;
                        _loc3_ = Math.ceil(Math.round(ball_mc._y + ball_mc.velY - brickYY) / brickHeight) - 1;
                        nextBX = ball_mc._x + ball_mc.velX;
                        nextBY = ball_mc._y + ball_mc.velY;
                        checkGrid(nextBX,nextBY,3);
                     }
                  }
               }
               else
               {
                  _loc2_ = Math.ceil(Math.round(_loc4_ - brickXX) / brickWidth) - 1;
                  _loc3_ = Math.ceil(Math.round(_loc7_ - brickYY) / brickHeight) - 1;
                  nextBX = _loc4_;
                  nextBY = _loc7_;
                  if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,2) == 0)
                  {
                     _loc2_ = Math.ceil(Math.round(_loc6_ - brickXX) / brickWidth) - 1;
                     _loc3_ = Math.ceil(Math.round(_loc5_ - brickYY) / brickHeight) - 1;
                     nextBX = _loc6_;
                     nextBY = _loc5_;
                     if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,1) == 0)
                     {
                        _loc2_ = Math.ceil(Math.round(ball_mc._x + ball_mc.velX - brickXX) / brickWidth) - 1;
                        _loc3_ = Math.ceil(Math.round(ball_mc._y + ball_mc.velY - brickYY) / brickHeight) - 1;
                        nextBX = ball_mc._x + ball_mc.velX;
                        nextBY = ball_mc._y + ball_mc.velY;
                        checkGrid(nextBX,nextBY,3);
                     }
                  }
               }
            }
            else if(_loc4_ != 0)
            {
               _loc2_ = Math.ceil(Math.round(_loc4_ - brickXX) / brickWidth) - 1;
               _loc3_ = Math.ceil(Math.round(_loc7_ - brickYY) / brickHeight) - 1;
               nextBX = _loc4_;
               nextBY = _loc7_;
               if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,2) == 0)
               {
                  _loc2_ = Math.ceil(Math.round(_loc4_ - brickXX) / brickWidth) - 1;
                  _loc3_ = Math.ceil(Math.round(_loc7_ - brickYY) / brickHeight) - 1;
                  nextBX = ball_mc._x + ball_mc.velX;
                  nextBY = ball_mc._y + ball_mc.velY;
                  checkGrid(nextBX,nextBY,3);
               }
            }
            else if(_loc6_ != 0)
            {
               _loc2_ = Math.ceil(Math.round(_loc6_ - brickXX) / brickWidth) - 1;
               _loc3_ = Math.ceil(Math.round(_loc5_ - brickYY) / brickHeight) - 1;
               nextBX = _loc6_;
               nextBY = _loc5_;
               if((!arr_brick[_loc3_][_loc2_] || arr_brick[_loc3_][_loc2_] == 0) && checkGrid(nextBX,nextBY,1) == 0)
               {
                  _loc2_ = Math.ceil(Math.round(_loc6_ - brickXX) / brickWidth) - 1;
                  _loc3_ = Math.ceil(Math.round(_loc5_ - brickYY) / brickHeight) - 1;
                  nextBX = ball_mc._x + ball_mc.velX;
                  nextBY = ball_mc._y + ball_mc.velY;
                  checkGrid(nextBX,nextBY,3);
               }
            }
            else
            {
               checkGrid(nextBX,nextBY,3);
            }
            if(Math.abs(ball_mc._x - nextBX) > Math.abs(brickWidth))
            {
               b_X = Math.ceil(Math.round(ball_mc._x - brickXX) / brickWidth) - 1;
               b_Y = Math.ceil(Math.round(ball_mc._y - brickYY) / brickHeight) - 1;
            }
            else
            {
               b_X = Math.ceil(Math.round(nextBX - brickXX) / brickWidth) - 1;
               b_Y = Math.ceil(Math.round(nextBY - brickYY) / brickHeight) - 1;
            }
            if(ball_mc._y < myBottom + 60)
            {
               if(ball_mc._y > bat_mc._y - rBall)
               {
                  batBounds = bat_mc.getBounds(_root);
                  upperBat = batBounds.xMin;
                  lowerBat = batBounds.xMax;
                  if(ball_mc._x > upperBat - rBall && ball_mc._x < lowerBat + rBall && ball_mc._y < bat_mc._y + rBall * 2)
                  {
                     scoreK = 0;
                     if(ball_mc._x > bat_mc._x)
                     {
                        _loc9_ = lowerBat - ball_mc._x;
                        ang = - (90 - (bat_mc._width / 2 - _loc9_));
                        if(ang > -40)
                        {
                           ang = -40;
                        }
                     }
                     if(ball_mc._x < bat_mc._x)
                     {
                        ang = - (90 + (lowerBat - bat_mc._width / 2 - ball_mc._x));
                        if(ang < -130)
                        {
                           ang = -130;
                        }
                     }
                     if(!playerServe_bln)
                     {
                        ball_mc.velY = Math.sin(ang * 3.141592653589793 / 180) * speed;
                        ball_mc.velX = Math.cos(ang * 3.141592653589793 / 180) * speed;
                     }
                     ball_mc._y = bat_mc._y - rBall;
                     if(bonusH_bln == 1)
                     {
                        if(getTimer() < bonusHTime)
                        {
                           bonusH(1);
                        }
                        else
                        {
                           bonusH(0);
                        }
                     }
                  }
               }
            }
            else if(balls < 2)
            {
               ball_mc._y = bat_mc._y - rBall;
               ball_mc._x = bat_mc._x;
               ball_mc.velX = 0;
               ball_mc.velY = 0;
               lvl_balls--;
               showBalls();
               playerServe_bln = true;
               if(lvl_balls == 0)
               {
                  gover();
               }
            }
            else
            {
               balls--;
               removeMovieClip(ballArray[b]);
               ballArray.splice(b,1);
            }
            if(ball_mc._y > myTop + ball_mc._width / 2)
            {
               if(arr_brick[b_Y][b_X] && arr_brick[b_Y][b_X] != 0)
               {
                  angles(b_Y,b_X,nextBX,nextBY);
                  if(angBall < 0 && Math.abs(angBall) < Math.abs(angBrickMin) && Math.abs(angBall) > Math.abs(angBrickMax))
                  {
                     if(!bonusNeutralizerBall_bln)
                     {
                        ball_mc._y = arr_brick[b_Y][b_X]._y - rBall;
                     }
                     if(arr_brick[b_Y - 1][b_X] && arr_brick[b_Y - 1][b_X] != 0)
                     {
                        if(ball_mc.H - arr_brick[b_Y - 1][b_X].H < 0)
                        {
                           replaceBrick(b_Y - 1,b_X,1);
                        }
                        else if(ball_mc.H - arr_brick[b_Y - 1][b_X].H == 0)
                        {
                           removeBrickBomb(b_Y - 1,b_X);
                           removeBrick(b_Y - 1,b_X,1);
                        }
                        else
                        {
                           removeBrickBomb(b_Y - 1,b_X);
                           removeBrick(b_Y - 1,b_X,1);
                        }
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H < 0)
                     {
                        replaceBrick(b_Y,b_X,2);
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H == 0)
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,2);
                     }
                     else
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,2);
                     }
                  }
                  else if(angBall > 0 && Math.abs(angBall) < Math.abs(angBrickMinDN) && Math.abs(angBall) > Math.abs(angBrickMaxDN))
                  {
                     if(!bonusNeutralizerBall_bln)
                     {
                        ball_mc._y = arr_brick[b_Y][b_X]._y + brickHeight + rBall;
                     }
                     if(arr_brick[b_Y + 1][b_X] && arr_brick[b_Y + 1][b_X] != 0)
                     {
                        if(ball_mc.H - arr_brick[b_Y + 1][b_X].H < 0)
                        {
                           replaceBrick(b_Y + 1,b_X,1);
                        }
                        else if(ball_mc.H - arr_brick[b_Y + 1][b_X].H == 0)
                        {
                           removeBrickBomb(b_Y + 1,b_X);
                           removeBrick(b_Y + 1,b_X,1);
                        }
                        else
                        {
                           removeBrickBomb(b_Y + 1,b_X);
                           removeBrick(b_Y + 1,b_X,1);
                        }
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H < 0)
                     {
                        replaceBrick(b_Y,b_X,2);
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H == 0)
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,2);
                     }
                     else
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,2);
                     }
                  }
                  else if(Math.abs(angBall) > 90)
                  {
                     ball_mc._x = arr_brick[b_Y][b_X]._x - rBall;
                     if(arr_brick[b_Y][b_X - 1] && arr_brick[b_Y][b_X - 1] != 0)
                     {
                        if(ball_mc.H - arr_brick[b_Y][b_X - 1].H < 0)
                        {
                           replaceBrick(b_Y,b_X - 1,2);
                        }
                        else if(ball_mc.H - arr_brick[b_Y][b_X - 1].H == 0)
                        {
                           removeBrickBomb(b_Y,b_X - 1);
                           removeBrick(b_Y,b_X - 1,2);
                        }
                        else
                        {
                           removeBrickBomb(b_Y,b_X - 1);
                           removeBrick(b_Y,b_X - 1,2);
                        }
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H < 0)
                     {
                        replaceBrick(b_Y,b_X,1);
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H == 0)
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,1);
                     }
                     else
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,1);
                     }
                  }
                  else
                  {
                     if(ang == -90)
                     {
                        if(ball_mc.velY < 0)
                        {
                           ang = 90;
                        }
                        else if(ball_mc.velY > 0)
                        {
                           ang = -90;
                        }
                        ball_mc.velY = Math.sin(ang * 3.141592653589793 / 180) * speed;
                        ball_mc.velX = Math.cos(ang * 3.141592653589793 / 180) * speed;
                     }
                     ball_mc._x = arr_brick[b_Y][b_X]._x + brickWidth + rBall;
                     if(arr_brick[b_Y][b_X + 1] && arr_brick[b_Y][b_X + 1] != 0)
                     {
                        if(ball_mc.H - arr_brick[b_Y][b_X + 1].H < 0)
                        {
                           replaceBrick(b_Y,b_X + 1,2);
                        }
                        else if(ball_mc.H - arr_brick[b_Y][b_X + 1].H == 0)
                        {
                           removeBrickBomb(b_Y,b_X + 1);
                           removeBrick(b_Y,b_X + 1,2);
                        }
                        else
                        {
                           removeBrickBomb(b_Y,b_X + 1);
                           removeBrick(b_Y,b_X + 1,2);
                        }
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H < 0)
                     {
                        replaceBrick(b_Y,b_X,1);
                     }
                     else if(ball_mc.H - arr_brick[b_Y][b_X].H == 0)
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,1);
                     }
                     else
                     {
                        removeBrickBomb(b_Y,b_X);
                        removeBrick(b_Y,b_X,1);
                     }
                  }
               }
            }
            else
            {
               ball_mc._y -= ball_mc.velY;
               ball_mc.velY *= -1;
            }
            if(ball_mc._x <= myLeft + ball_mc._width / 2)
            {
               ball_mc._x = myLeft + ball_mc._width / 2;
               ball_mc.velX *= -1;
            }
            if(ball_mc._x >= myRight - ball_mc._width / 2)
            {
               ball_mc._x = myRight - ball_mc._width / 2;
               ball_mc.velX *= -1;
            }
         }
         b--;
      }
   }
   else
   {
      aura_mc._alpha = 0;
      _loc8_ = 0;
      while(_loc8_ < 5)
      {
         arr_aura[_loc8_].removeMovieClip();
         _loc8_ = _loc8_ + 1;
      }
   }
}
function checkGrid(X, Y, F)
{
   var _loc1_ = 0;
   var _loc2_ = 0;
   if(F == 1)
   {
      _loc1_ = Math.ceil(Math.round(X - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - rBall - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBY -= rBall;
         return 1;
      }
      _loc1_ = Math.ceil(Math.round(X - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y + rBall - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBY += rBall;
         return 1;
      }
      return 0;
   }
   if(F == 2)
   {
      _loc1_ = Math.ceil(Math.round(X - rBall - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBX -= rBall;
         return 1;
      }
      _loc1_ = Math.ceil(Math.round(X + rBall - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBX += rBall;
         return 1;
      }
      return 0;
   }
   if(F == 3)
   {
      _loc1_ = Math.ceil(Math.round(X - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         return undefined;
      }
      _loc1_ = Math.ceil(Math.round(X - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBY -= rBall / 2;
         return undefined;
      }
      _loc1_ = Math.ceil(Math.round(X - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y + rBall - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBY += rBall;
         return undefined;
      }
      _loc1_ = Math.ceil(Math.round(X - rBall - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBX -= rBall;
         return undefined;
      }
      _loc1_ = Math.ceil(Math.round(X + rBall - brickXX) / brickWidth) - 1;
      _loc2_ = Math.ceil(Math.round(Y - brickYY) / brickHeight) - 1;
      if(arr_brick[_loc2_][_loc1_] && arr_brick[_loc2_][_loc1_] != 0)
      {
         nextBX += rBall;
         return undefined;
      }
      return undefined;
   }
}
function angles(y1, x1, BX, BY)
{
   brickBounds = arr_brick[y1][x1].getBounds(_root);
   angBall = angle(ball_mc._x,BX,ball_mc._y,BY);
   angBrickMin = angle(brickBounds.xMin,BX,brickBounds.yMin,BY);
   angBrickMax = angle(brickBounds.xMax,BX,brickBounds.yMin,BY);
   angBrickMinDN = angle(brickBounds.xMin,BX,brickBounds.yMax,BY);
   angBrickMaxDN = angle(brickBounds.xMax,BX,brickBounds.yMax,BY);
}
function angle(x1, x2, y1, y2)
{
   var _loc2_ = x1 - x2;
   var _loc1_ = y1 - y2;
   var _loc3_ = Math.atan2(_loc1_,_loc2_);
   return gradus = _loc3_ * 180 / 3.141592653589793;
}
function batMove()
{
   if(gamestate == gamest && !ispaused)
   {
      if(Key.isDown(37))
      {
         bat_mc._x -= batSpeed;
      }
      else if(Key.isDown(39))
      {
         bat_mc._x += batSpeed;
      }
      if(playerServe_bln)
      {
         ball_mc._x = bat_mc._x;
      }
      if(bat_mc._x > myRight)
      {
         bat_mc._x = myRight;
      }
      if(bat_mc._x < myLeft)
      {
         bat_mc._x = myLeft;
      }
   }
}
function gover()
{
   if(lvl_num < sub_node || lvl_balls == 0)
   {
      gameOverSound.attachSound("gameOverSound");
      gameOverSound.start();
   }
   Mouse.show();
   _parent.setScore(score);
   _parent.gameOver();
   var _loc3_ = balls - 1;
   while(_loc3_ >= 0)
   {
      ballArray[_loc3_].removeMovieClip();
      ballArray[_loc3_] = undefined;
      _loc3_ = _loc3_ - 1;
   }
   ball_mc = ballArray[0];
   var _loc4_ = 0;
   var _loc2_;
   while(_loc4_ < yy)
   {
      _loc2_ = 0;
      while(_loc2_ < xx)
      {
         arr_brick[_loc4_][_loc2_].removeMovieClip();
         arr_brick[_loc4_][_loc2_] = null;
         _loc2_ = _loc2_ + 1;
      }
      _loc4_ = _loc4_ + 1;
   }
   aura_mc._alpha = 0;
   _loc4_ = 0;
   while(_loc4_ < 5)
   {
      arr_aura[_loc4_].removeMovieClip();
      _loc4_ = _loc4_ + 1;
   }
   lvl_num = 0;
   score = 0;
   kolBlock = 0;
   gamestate = menust;
}
function showBalls()
{
   if(lvl_balls >= 4)
   {
      bg_mc.b1._alpha = 100;
      bg_mc.b2._alpha = 100;
      bg_mc.b3._alpha = 100;
   }
   if(lvl_balls == 3)
   {
      bg_mc.b1._alpha = 100;
      bg_mc.b2._alpha = 100;
      bg_mc.b3._alpha = 0;
   }
   if(lvl_balls == 2)
   {
      bg_mc.b1._alpha = 100;
      bg_mc.b2._alpha = 0;
      bg_mc.b3._alpha = 0;
   }
   if(lvl_balls <= 1)
   {
      bg_mc.b1._alpha = 0;
      bg_mc.b2._alpha = 0;
      bg_mc.b3._alpha = 0;
   }
}
function serveMouse()
{
   if(!ispaused && ball_mc != undefined)
   {
      if(playerServe_bln)
      {
         batBounds = bat_mc.getBounds(_root);
         upperBat = batBounds.xMin;
         lowerBat = batBounds.xMax;
         if(ball_mc._x > bat_mc._x)
         {
            tmp_x = lowerBat - ball_mc._x;
            ang = - (90 - (bat_mc._width / 2 - tmp_x));
            if(ang > -40)
            {
               ang = -40;
            }
         }
         if(ball_mc._x < bat_mc._x)
         {
            ang = - (90 + (lowerBat - bat_mc._width / 2 - ball_mc._x));
            if(ang < -130)
            {
               ang = -130;
            }
         }
         ball_mc.velY = -1 * speed;
         ball_mc.velX = 6.123031769111886e-17 * speed;
         if(bat_mc._x < 400)
         {
            ball_mc.velY = -0.7071067811865476 * speed;
            ball_mc.velX = -0.7071067811865475 * speed;
            ang = -135;
         }
         else
         {
            ball_mc.velY = -0.7071067811865475 * speed;
            ball_mc.velX = 0.7071067811865476 * speed;
            ang = -45;
         }
         playerServe_bln = false;
         launchBallSound.attachSound("launchBallSound");
         launchBallSound.start();
      }
   }
}
function gamePause(_flag)
{
   if(_flag == true)
   {
      ispaused = 1;
      gamePaused_bln = 1;
   }
   else
   {
      ispaused = 0;
      gamePaused_bln = 0;
   }
}
function serveSpace()
{
   if(Key.getCode() == 32)
   {
      serveMouse();
   }
   if(Key.getCode() == 80)
   {
      if(gamePaused_bln == 0)
      {
         ispaused ^= 1;
      }
   }
}
function createBrick(Obj, n)
{
   var _loc1_ = 0;
   var _loc4_;
   while(_loc1_ < 20)
   {
      _loc4_ = 0;
      while(_loc4_ < 20)
      {
         arr_brick[_loc1_][_loc4_].removeMovieClip();
         arr_brick[_loc1_][_loc4_] = null;
         _loc4_ = _loc4_ + 1;
      }
      _loc1_ = _loc1_ + 1;
   }
   _loc1_ = 0;
   while(_loc1_ < yy)
   {
      arr_brick[_loc1_] = [];
      _loc1_ = _loc1_ + 1;
   }
   _loc4_ = 0;
   _loc1_ = 0;
   while(_loc1_ < n)
   {
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX] = attachMovie("block1_mc","block1" + (depth1 + _loc1_) + "_mc",depth1 + _loc1_);
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].bN = Obj.bricks[lvl_num]["brick" + _loc1_].bN;
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].col = Obj.bricks[lvl_num]["brick" + _loc1_].bC;
      if(Obj.bricks[lvl_num]["brick" + _loc1_].bC == 2 || Obj.bricks[lvl_num]["brick" + _loc1_].bC == 8)
      {
         arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].H = 20;
      }
      else if(Obj.bricks[lvl_num]["brick" + _loc1_].bC == 3)
      {
         arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].H = 100;
      }
      else if(Obj.bricks[lvl_num]["brick" + _loc1_].bC != 0)
      {
         arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].H = 10;
      }
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].bonus = Obj.bricks[lvl_num]["brick" + _loc1_].bonus;
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX]._x = Obj.bricks[lvl_num]["brick" + _loc1_].bX * brickWidth + brickXX;
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX]._y = Obj.bricks[lvl_num]["brick" + _loc1_].bY * brickHeight + brickYY;
      arr_brick[Obj.bricks[lvl_num]["brick" + _loc1_].bY][Obj.bricks[lvl_num]["brick" + _loc1_].bX].gotoAndStop(Obj.bricks[lvl_num]["brick" + _loc1_].bC);
      if(Obj.bricks[lvl_num]["brick" + _loc1_].bC != 8 && Obj.bricks[lvl_num]["brick" + _loc1_].bC != 9 && Obj.bricks[lvl_num]["brick" + _loc1_].bC != 3)
      {
         kolBlock++;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function replaceBrick(Y, X, XY_bln)
{
   if(arr_brick[Y][X].col != 8 && arr_brick[Y][X].col != 9)
   {
      arr_brick[Y][X].H -= ball_mc.H;
      if(arr_brick[Y][X].col == 2 && arr_brick[Y][X].H == 10)
      {
         hit_green_pegSound.attachSound("hit_green_pegSound");
         hit_green_pegSound.start();
         arr_brick[Y][X].gotoAndStop(1);
      }
      if(XY_bln == 1)
      {
         ball_mc.velX *= -1;
      }
      if(XY_bln == 2)
      {
         ball_mc.velY *= -1;
      }
   }
   else
   {
      if(XY_bln == 1)
      {
         ball_mc.velX *= -1;
      }
      if(XY_bln == 2)
      {
         ball_mc.velY *= -1;
      }
      polyarity *= -1;
   }
   if(arr_brick[Y][X].col == 8)
   {
      arr_brick[Y][X].gotoAndStop(9);
      arr_brick[Y][X].col = 9;
   }
   else if(arr_brick[Y][X].col == 9)
   {
      arr_brick[Y][X].gotoAndStop(8);
      arr_brick[Y][X].col = 8;
   }
}
function removeBrick(Y, X, XY_bln)
{
   if(arr_brick[Y][X].col != 8 && arr_brick[Y][X].col != 9 && arr_brick[Y][X].col != 3 && arr_brick[Y][X].col != 5)
   {
      kolBlock--;
   }
   var _loc1_;
   if(arr_brick[Y][X].col != 8 && arr_brick[Y][X].col != 9 && arr_brick[Y][X].col != 7)
   {
      if(arr_brick[Y][X].col == 6)
      {
         hit_multiball_brickSound.attachSound("hit_multiball_brickSound");
         hit_multiball_brickSound.start();
         multiBall(Y,X);
      }
      if(arr_brick[Y][X].col == 1)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
         hit_blue_brickSound.attachSound("hit_blue_brickSound");
         hit_blue_brickSound.start();
      }
      if(arr_brick[Y][X].col == 11)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
         hit_powerup_crocSound.attachSound("hit_powerup_crocSound");
         hit_powerup_crocSound.start();
      }
      if(arr_brick[Y][X].col == 12)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
         hit_powerup_crocSound.attachSound("hit_powerup_leopardSound");
         hit_powerup_crocSound.start();
      }
      if(arr_brick[Y][X].col == 13)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
         hit_powerup_crocSound.attachSound("hit_powerup_zebraSound");
         hit_powerup_crocSound.start();
      }
      if(arr_brick[Y][X].col == 2)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
         hit_blue_brickSound.attachSound("hit_blue_brickSound");
         hit_blue_brickSound.start();
      }
      if(arr_brick[Y][X].col == 3)
      {
         score += 100;
      }
      if(arr_brick[Y][X].col == 4)
      {
         score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
      }
      _loc1_ = 0;
      while(_loc1_ < 2)
      {
         if(arr_brick[Y][X].bN == brick10[_loc1_].bN)
         {
            brick10[_loc1_] = 0;
         }
         _loc1_ = _loc1_ + 1;
      }
      if(arr_brick[Y][X].col == 5)
      {
         arr_brick[Y][X].gotoAndStop(15);
         scoreK++;
      }
      else
      {
         arr_brick[Y][X].gotoAndStop(14);
         scoreK++;
      }
      arr_brick[Y][X] = 0;
      if(XY_bln == 1)
      {
         ball_mc.velX *= -1;
      }
      if(XY_bln == 2)
      {
         ball_mc.velY *= -1;
      }
   }
   else
   {
      if(XY_bln == 1)
      {
         ball_mc.velX *= -1;
      }
      if(XY_bln == 2)
      {
         ball_mc.velY *= -1;
      }
   }
   score_mc.score_text = score;
   var _loc2_;
   if(kolBlock == 0)
   {
      _loc2_ = 0;
      while(_loc2_ < yy)
      {
         _loc1_ = 0;
         while(_loc1_ < xx)
         {
            if(arr_brick[_loc2_][_loc1_] && (arr_brick[_loc2_][_loc1_].col != 8 && arr_brick[_loc2_][_loc1_].col != 9 && arr_brick[_loc2_][_loc1_].col != 3 && arr_brick[_loc2_][_loc1_].col != 5))
            {
               kolBlock++;
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(kolBlock < 0)
      {
         kolBlock = 0;
      }
   }
   if(kolBlock == 0)
   {
      nextLevel_mc = attachMovie("nextLevel_mc","nextLevel_mc",depth6 + 2);
      nextLevel_mc._x = 265;
      nextLevel_mc._y = 210;
      numBonus = 0;
      if(lvl_num < sub_node - 1)
      {
         nextLevel_mc.gotoAndStop(1);
         victorySound.attachSound("victorySound");
         victorySound.start();
      }
      else
      {
         nextLevel_mc.gotoAndStop(2);
         victorySound.attachSound("victorySound");
         victorySound.start();
         nextLevel_mc.txtVictory.text = String(txtVictory);
      }
      if(gamestate != menust)
      {
         lvl_num++;
      }
      gamestate = menust;
      aura_mc._alpha = 0;
      _loc2_ = 0;
      while(_loc2_ < 5)
      {
         arr_aura[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      stop();
   }
}
function multiBall(Y, X)
{
   var i = balls;
   while(i < balls + 2)
   {
      var j = 0;
      while(j < balls + 2)
      {
         if(eval("ball" + j + "_mc") == undefined)
         {
            ballArray[i] = attachMovie("ball_mc","ball" + j + "_mc",depth5 + j);
            ballArray[i]._y = arr_brick[Y][X]._y + brickHeight / 2;
            ballArray[i]._x = arr_brick[Y][X]._x + brickWidth / 2 - 4 + i * 4;
            ballArray[i].H = 10;
            ballArray[i].velX = 3;
            ballArray[i].velY = -1 * (speed - 3);
            break;
         }
         j++;
      }
      i++;
   }
   balls += 2;
}
function removeBrickBomb(Y, X)
{
   var _loc2_;
   var _loc1_;
   if(arr_brick[Y][X].col != 8 && arr_brick[Y][X].col != 9)
   {
      if(arr_brick[Y][X].col == 5)
      {
         pick_brick_starts_to_moveSound.attachSound("pick_brick_starts_to_moveSound");
         pick_brick_starts_to_moveSound.start();
         _loc2_ = -1;
         while(_loc2_ < 2)
         {
            _loc1_ = -1;
            while(_loc1_ < 2)
            {
               if(arr_brick[Y + _loc2_][X + _loc1_] && arr_brick[Y + _loc2_][X + _loc1_] != 0 && arr_brick[Y + _loc2_][X + _loc1_] != arr_brick[Y][X])
               {
                  if(ball_mc.H - arr_brick[Y + _loc2_][X + _loc1_].H < 0)
                  {
                     replaceBrick(Y + _loc2_,X + _loc1_);
                  }
                  else if(arr_brick[Y + _loc2_][X + _loc1_].col != 5)
                  {
                     removeBrick(Y + _loc2_,X + _loc1_);
                  }
                  else if(_loc2_ || _loc1_)
                  {
                     t1++;
                     tempX[t1] = X + _loc1_;
                     tempY[t1] = Y + _loc2_;
                     score += 10 * (lvl_num + 1) + scoreK * (lvl_num + 1);
                  }
               }
               _loc1_ = _loc1_ + 1;
            }
            _loc2_ = _loc2_ + 1;
         }
         if(arr_brick[Y][X] && arr_brick[Y][X] != 0)
         {
            kolBlock--;
            removeBrick(Y,X);
         }
         while(t1 > 0)
         {
            removeBrickBomb(tempY[t1],tempX[t1]);
            t1--;
         }
         if(t1 == 0)
         {
            kolBlock++;
         }
      }
   }
}
function loadXml()
{
   var _loc1_ = new XML("<levels cell=\"25\" column=\"11\" ><level lvl_num=\"1\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"0\" bX=\"0\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"1\" bX=\"1\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"2\" bX=\"2\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"3\" bX=\"3\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"4\" bX=\"4\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"5\" bX=\"5\" bY=\"0\" bC=\"5\" bonus=\"0\"/><brick bN=\"6\" bX=\"6\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"7\" bX=\"7\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"8\" bX=\"8\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"9\" bX=\"9\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"10\" bX=\"10\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"11\" bX=\"0\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"14\" bX=\"3\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"15\" bX=\"4\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"16\" bX=\"5\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"17\" bX=\"6\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"18\" bX=\"7\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"21\" bX=\"10\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"27\" bX=\"5\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"67\" bX=\"1\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"100\" bX=\"1\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"101\" bX=\"2\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"6\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"107\" bX=\"8\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"112\" bX=\"2\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"113\" bX=\"3\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"114\" bX=\"4\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"115\" bX=\"5\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"116\" bX=\"6\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"118\" bX=\"8\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"124\" bX=\"3\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"125\" bX=\"4\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"126\" bX=\"5\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"127\" bX=\"6\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"128\" bX=\"7\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"136\" bX=\"4\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"137\" bX=\"5\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"138\" bX=\"6\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"148\" bX=\"5\" bY=\"13\" bC=\"3\" bonus=\"0\"/></level><level lvl_num=\"2\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"33\" bX=\"0\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"34\" bX=\"1\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"37\" bX=\"4\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"38\" bX=\"5\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"39\" bX=\"6\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"44\" bX=\"0\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"45\" bX=\"1\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"48\" bX=\"4\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"50\" bX=\"6\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"54\" bX=\"10\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"55\" bX=\"0\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"56\" bX=\"1\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"58\" bX=\"3\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"59\" bX=\"4\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"61\" bX=\"6\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"62\" bX=\"7\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"64\" bX=\"9\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"65\" bX=\"10\" bY=\"5\" bC=\"3\" bonus=\"0\"/><brick bN=\"66\" bX=\"0\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"67\" bX=\"1\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"69\" bX=\"3\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"6\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"76\" bX=\"10\" bY=\"6\" bC=\"3\" bonus=\"0\"/><brick bN=\"77\" bX=\"0\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"5\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"80\" bX=\"3\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"84\" bX=\"7\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"87\" bX=\"10\" bY=\"7\" bC=\"3\" bonus=\"0\"/><brick bN=\"88\" bX=\"0\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"5\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"98\" bX=\"10\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"99\" bX=\"0\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"100\" bX=\"1\" bY=\"9\" bC=\"5\" bonus=\"0\"/><brick bN=\"101\" bX=\"2\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"110\" bX=\"0\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"111\" bX=\"1\" bY=\"10\" bC=\"5\" bonus=\"0\"/><brick bN=\"112\" bX=\"2\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"113\" bX=\"3\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"114\" bX=\"4\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"115\" bX=\"5\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"116\" bX=\"6\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"121\" bX=\"0\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"122\" bX=\"1\" bY=\"11\" bC=\"5\" bonus=\"0\"/><brick bN=\"123\" bX=\"2\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"124\" bX=\"3\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"125\" bX=\"4\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"126\" bX=\"5\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"127\" bX=\"6\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"128\" bX=\"7\" bY=\"11\" bC=\"2\" bonus=\"0\"/></level><level lvl_num=\"3\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"1\" bX=\"1\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"9\" bX=\"9\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"13\" bX=\"2\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"19\" bX=\"8\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"25\" bX=\"3\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"29\" bX=\"7\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"34\" bX=\"1\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"45\" bX=\"1\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"5\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"5\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"6\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"134\" bX=\"2\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"135\" bX=\"3\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"136\" bX=\"4\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"137\" bX=\"5\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"138\" bX=\"6\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"139\" bX=\"7\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"140\" bX=\"8\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"144\" bX=\"1\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"146\" bX=\"3\" bY=\"13\" bC=\"3\" bonus=\"0\"/><brick bN=\"148\" bX=\"5\" bY=\"13\" bC=\"3\" bonus=\"0\"/><brick bN=\"150\" bX=\"7\" bY=\"13\" bC=\"3\" bonus=\"0\"/><brick bN=\"152\" bX=\"9\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"154\" bX=\"0\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"156\" bX=\"2\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"158\" bX=\"4\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"160\" bX=\"6\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"162\" bX=\"8\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"164\" bX=\"10\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"166\" bX=\"1\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"167\" bX=\"2\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"168\" bX=\"3\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"169\" bX=\"4\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"170\" bX=\"5\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"171\" bX=\"6\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"172\" bX=\"7\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"173\" bX=\"8\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"174\" bX=\"9\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"180\" bX=\"4\" bY=\"16\" bC=\"1\" bonus=\"0\"/><brick bN=\"181\" bX=\"5\" bY=\"16\" bC=\"1\" bonus=\"0\"/><brick bN=\"182\" bX=\"6\" bY=\"16\" bC=\"1\" bonus=\"0\"/></level><level lvl_num=\"4\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"9\" bX=\"9\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"19\" bX=\"8\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"20\" bX=\"9\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"21\" bX=\"10\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"23\" bX=\"1\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"24\" bX=\"2\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"25\" bX=\"3\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"30\" bX=\"8\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"31\" bX=\"9\" bY=\"2\" bC=\"5\" bonus=\"0\"/><brick bN=\"32\" bX=\"10\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"34\" bX=\"1\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"45\" bX=\"1\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"5\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"56\" bX=\"1\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"58\" bX=\"3\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"67\" bX=\"1\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"69\" bX=\"3\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"80\" bX=\"3\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"6\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"84\" bX=\"7\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"107\" bX=\"8\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"118\" bX=\"8\" bY=\"10\" bC=\"5\" bonus=\"0\"/><brick bN=\"119\" bX=\"9\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"122\" bX=\"1\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"128\" bX=\"7\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"129\" bX=\"8\" bY=\"11\" bC=\"3\" bonus=\"0\"/><brick bN=\"130\" bX=\"9\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"132\" bX=\"0\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"133\" bX=\"1\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"134\" bX=\"2\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"139\" bX=\"7\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"140\" bX=\"8\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"141\" bX=\"9\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"143\" bX=\"0\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"144\" bX=\"1\" bY=\"13\" bC=\"5\" bonus=\"0\"/><brick bN=\"145\" bX=\"2\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"154\" bX=\"0\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"155\" bX=\"1\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"156\" bX=\"2\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"166\" bX=\"1\" bY=\"15\" bC=\"1\" bonus=\"0\"/></level><level lvl_num=\"5\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"11\" bX=\"0\" bY=\"1\" bC=\"2\" bonus=\"0\"/><brick bN=\"13\" bX=\"2\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"15\" bX=\"4\" bY=\"1\" bC=\"2\" bonus=\"0\"/><brick bN=\"17\" bX=\"6\" bY=\"1\" bC=\"2\" bonus=\"0\"/><brick bN=\"19\" bX=\"8\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"21\" bX=\"10\" bY=\"1\" bC=\"2\" bonus=\"0\"/><brick bN=\"22\" bX=\"0\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"24\" bX=\"2\" bY=\"2\" bC=\"2\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"27\" bX=\"5\" bY=\"2\" bC=\"6\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"30\" bX=\"8\" bY=\"2\" bC=\"2\" bonus=\"0\"/><brick bN=\"32\" bX=\"10\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"33\" bX=\"0\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"37\" bX=\"4\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"38\" bX=\"5\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"39\" bX=\"6\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"44\" bX=\"0\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"48\" bX=\"4\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"50\" bX=\"6\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"54\" bX=\"10\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"55\" bX=\"0\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"59\" bX=\"4\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"3\" bonus=\"0\"/><brick bN=\"61\" bX=\"6\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"65\" bX=\"10\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"66\" bX=\"0\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"3\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"76\" bX=\"10\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"77\" bX=\"0\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"3\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"87\" bX=\"10\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"88\" bX=\"0\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"98\" bX=\"10\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"3\" bonus=\"0\"/></level><level lvl_num=\"6\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"0\" bX=\"0\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"1\" bX=\"1\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"2\" bX=\"2\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"3\" bX=\"3\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"4\" bX=\"4\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"5\" bX=\"5\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"6\" bX=\"6\" bY=\"0\" bC=\"2\" bonus=\"0\"/><brick bN=\"9\" bX=\"9\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"10\" bX=\"10\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"11\" bX=\"0\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"20\" bX=\"9\" bY=\"1\" bC=\"6\" bonus=\"0\"/><brick bN=\"21\" bX=\"10\" bY=\"1\" bC=\"3\" bonus=\"0\"/><brick bN=\"22\" bX=\"0\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"30\" bX=\"8\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"31\" bX=\"9\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"32\" bX=\"10\" bY=\"2\" bC=\"3\" bonus=\"0\"/><brick bN=\"33\" bX=\"0\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"44\" bX=\"0\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"50\" bX=\"6\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"54\" bX=\"10\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"55\" bX=\"0\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"61\" bX=\"6\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"62\" bX=\"7\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"64\" bX=\"9\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"65\" bX=\"10\" bY=\"5\" bC=\"3\" bonus=\"0\"/><brick bN=\"66\" bX=\"0\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"76\" bX=\"10\" bY=\"6\" bC=\"3\" bonus=\"0\"/><brick bN=\"77\" bX=\"0\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"80\" bX=\"3\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"84\" bX=\"7\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"87\" bX=\"10\" bY=\"7\" bC=\"3\" bonus=\"0\"/><brick bN=\"88\" bX=\"0\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"98\" bX=\"10\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"99\" bX=\"0\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"101\" bX=\"2\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"107\" bX=\"8\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"109\" bX=\"10\" bY=\"9\" bC=\"3\" bonus=\"0\"/></level><level lvl_num=\"7\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"0\" bX=\"0\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"1\" bX=\"1\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"9\" bX=\"9\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"10\" bX=\"10\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"11\" bX=\"0\" bY=\"1\" bC=\"3\" bonus=\"0\"/><brick bN=\"12\" bX=\"1\" bY=\"1\" bC=\"6\" bonus=\"0\"/><brick bN=\"15\" bX=\"4\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"17\" bX=\"6\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"20\" bX=\"9\" bY=\"1\" bC=\"6\" bonus=\"0\"/><brick bN=\"21\" bX=\"10\" bY=\"1\" bC=\"3\" bonus=\"0\"/><brick bN=\"22\" bX=\"0\" bY=\"2\" bC=\"3\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"32\" bX=\"10\" bY=\"2\" bC=\"3\" bonus=\"0\"/><brick bN=\"33\" bX=\"0\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"37\" bX=\"4\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"39\" bX=\"6\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"44\" bX=\"0\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"48\" bX=\"4\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"50\" bX=\"6\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"54\" bX=\"10\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"55\" bX=\"0\" bY=\"5\" bC=\"3\" bonus=\"0\"/><brick bN=\"58\" bX=\"3\" bY=\"5\" bC=\"5\" bonus=\"0\"/><brick bN=\"59\" bX=\"4\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"61\" bX=\"6\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"62\" bX=\"7\" bY=\"5\" bC=\"5\" bonus=\"0\"/><brick bN=\"65\" bX=\"10\" bY=\"5\" bC=\"3\" bonus=\"0\"/><brick bN=\"66\" bX=\"0\" bY=\"6\" bC=\"3\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"69\" bX=\"3\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"76\" bX=\"10\" bY=\"6\" bC=\"3\" bonus=\"0\"/><brick bN=\"77\" bX=\"0\" bY=\"7\" bC=\"3\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"5\" bonus=\"0\"/><brick bN=\"80\" bX=\"3\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"84\" bX=\"7\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"5\" bonus=\"0\"/><brick bN=\"87\" bX=\"10\" bY=\"7\" bC=\"3\" bonus=\"0\"/><brick bN=\"88\" bX=\"0\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"98\" bX=\"10\" bY=\"8\" bC=\"3\" bonus=\"0\"/><brick bN=\"99\" bX=\"0\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"100\" bX=\"1\" bY=\"9\" bC=\"5\" bonus=\"0\"/><brick bN=\"101\" bX=\"2\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"107\" bX=\"8\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"5\" bonus=\"0\"/><brick bN=\"109\" bX=\"10\" bY=\"9\" bC=\"3\" bonus=\"0\"/><brick bN=\"110\" bX=\"0\" bY=\"10\" bC=\"3\" bonus=\"0\"/><brick bN=\"111\" bX=\"1\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"112\" bX=\"2\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"113\" bX=\"3\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"118\" bX=\"8\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"119\" bX=\"9\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"120\" bX=\"10\" bY=\"10\" bC=\"3\" bonus=\"0\"/><brick bN=\"121\" bX=\"0\" bY=\"11\" bC=\"3\" bonus=\"0\"/><brick bN=\"122\" bX=\"1\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"123\" bX=\"2\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"129\" bX=\"8\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"130\" bX=\"9\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"131\" bX=\"10\" bY=\"11\" bC=\"3\" bonus=\"0\"/><brick bN=\"132\" bX=\"0\" bY=\"12\" bC=\"3\" bonus=\"0\"/><brick bN=\"133\" bX=\"1\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"134\" bX=\"2\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"140\" bX=\"8\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"141\" bX=\"9\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"142\" bX=\"10\" bY=\"12\" bC=\"3\" bonus=\"0\"/><brick bN=\"143\" bX=\"0\" bY=\"13\" bC=\"3\" bonus=\"0\"/><brick bN=\"144\" bX=\"1\" bY=\"13\" bC=\"2\" bonus=\"0\"/><brick bN=\"152\" bX=\"9\" bY=\"13\" bC=\"2\" bonus=\"0\"/><brick bN=\"153\" bX=\"10\" bY=\"13\" bC=\"3\" bonus=\"0\"/><brick bN=\"154\" bX=\"0\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"155\" bX=\"1\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"163\" bX=\"9\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"164\" bX=\"10\" bY=\"14\" bC=\"3\" bonus=\"0\"/></level><level lvl_num=\"8\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"5\" bX=\"5\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"13\" bX=\"2\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"16\" bX=\"5\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"18\" bX=\"7\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"23\" bX=\"1\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"24\" bX=\"2\" bY=\"2\" bC=\"5\" bonus=\"0\"/><brick bN=\"25\" bX=\"3\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"27\" bX=\"5\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"29\" bX=\"7\" bY=\"2\" bC=\"5\" bonus=\"0\"/><brick bN=\"30\" bX=\"8\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"31\" bX=\"9\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"33\" bX=\"0\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"37\" bX=\"4\" bY=\"3\" bC=\"5\" bonus=\"0\"/><brick bN=\"38\" bX=\"5\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"5\" bonus=\"0\"/><brick bN=\"43\" bX=\"10\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"45\" bX=\"1\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"48\" bX=\"4\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"69\" bX=\"3\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"5\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"88\" bX=\"0\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"6\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"98\" bX=\"10\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"99\" bX=\"0\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"109\" bX=\"10\" bY=\"9\" bC=\"5\" bonus=\"0\"/><brick bN=\"110\" bX=\"0\" bY=\"10\" bC=\"5\" bonus=\"0\"/><brick bN=\"111\" bX=\"1\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"113\" bX=\"3\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"115\" bX=\"5\" bY=\"10\" bC=\"3\" bonus=\"0\"/><brick bN=\"116\" bX=\"6\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"120\" bX=\"10\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"121\" bX=\"0\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"123\" bX=\"2\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"126\" bX=\"5\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"127\" bX=\"6\" bY=\"11\" bC=\"5\" bonus=\"0\"/><brick bN=\"128\" bX=\"7\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"129\" bX=\"8\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"133\" bX=\"1\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"134\" bX=\"2\" bY=\"12\" bC=\"5\" bonus=\"0\"/><brick bN=\"135\" bX=\"3\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"137\" bX=\"5\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"138\" bX=\"6\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"141\" bX=\"9\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"143\" bX=\"0\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"145\" bX=\"2\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"148\" bX=\"5\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"151\" bX=\"8\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"152\" bX=\"9\" bY=\"13\" bC=\"5\" bonus=\"0\"/><brick bN=\"153\" bX=\"10\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"156\" bX=\"2\" bY=\"14\" bC=\"3\" bonus=\"0\"/><brick bN=\"159\" bX=\"5\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"163\" bX=\"9\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"169\" bX=\"4\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"170\" bX=\"5\" bY=\"15\" bC=\"5\" bonus=\"0\"/><brick bN=\"171\" bX=\"6\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"174\" bX=\"9\" bY=\"15\" bC=\"3\" bonus=\"0\"/><brick bN=\"181\" bX=\"5\" bY=\"16\" bC=\"1\" bonus=\"0\"/><brick bN=\"192\" bX=\"5\" bY=\"17\" bC=\"3\" bonus=\"0\"/></level><level lvl_num=\"9\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"5\" bX=\"5\" bY=\"0\" bC=\"5\" bonus=\"0\"/><brick bN=\"15\" bX=\"4\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"16\" bX=\"5\" bY=\"1\" bC=\"5\" bonus=\"0\"/><brick bN=\"17\" bX=\"6\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"25\" bX=\"3\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"2\" bonus=\"0\"/><brick bN=\"27\" bX=\"5\" bY=\"2\" bC=\"5\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"2\" bonus=\"0\"/><brick bN=\"29\" bX=\"7\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"37\" bX=\"4\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"38\" bX=\"5\" bY=\"3\" bC=\"5\" bonus=\"0\"/><brick bN=\"39\" bX=\"6\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"2\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"48\" bX=\"4\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"5\" bonus=\"0\"/><brick bN=\"50\" bX=\"6\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"2\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"58\" bX=\"3\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"59\" bX=\"4\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"5\" bonus=\"0\"/><brick bN=\"61\" bX=\"6\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"62\" bX=\"7\" bY=\"5\" bC=\"2\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"67\" bX=\"1\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"69\" bX=\"3\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"70\" bX=\"4\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"5\" bonus=\"0\"/><brick bN=\"72\" bX=\"6\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"73\" bX=\"7\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"2\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"80\" bX=\"3\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"81\" bX=\"4\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"5\" bonus=\"0\"/><brick bN=\"83\" bX=\"6\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"84\" bX=\"7\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"2\" bonus=\"0\"/><brick bN=\"89\" bX=\"1\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"92\" bX=\"4\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"5\" bonus=\"0\"/><brick bN=\"94\" bX=\"6\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"97\" bX=\"9\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"100\" bX=\"1\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"101\" bX=\"2\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"6\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"107\" bX=\"8\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"108\" bX=\"9\" bY=\"9\" bC=\"2\" bonus=\"0\"/><brick bN=\"111\" bX=\"1\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"112\" bX=\"2\" bY=\"10\" bC=\"2\" bonus=\"0\"/><brick bN=\"113\" bX=\"3\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"114\" bX=\"4\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"115\" bX=\"5\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"116\" bX=\"6\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"117\" bX=\"7\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"118\" bX=\"8\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"119\" bX=\"9\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"122\" bX=\"1\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"123\" bX=\"2\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"124\" bX=\"3\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"125\" bX=\"4\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"126\" bX=\"5\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"127\" bX=\"6\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"128\" bX=\"7\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"129\" bX=\"8\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"130\" bX=\"9\" bY=\"11\" bC=\"2\" bonus=\"0\"/><brick bN=\"134\" bX=\"2\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"135\" bX=\"3\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"136\" bX=\"4\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"137\" bX=\"5\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"138\" bX=\"6\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"139\" bX=\"7\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"140\" bX=\"8\" bY=\"12\" bC=\"2\" bonus=\"0\"/><brick bN=\"145\" bX=\"2\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"146\" bX=\"3\" bY=\"13\" bC=\"2\" bonus=\"0\"/><brick bN=\"147\" bX=\"4\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"148\" bX=\"5\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"149\" bX=\"6\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"150\" bX=\"7\" bY=\"13\" bC=\"2\" bonus=\"0\"/><brick bN=\"151\" bX=\"8\" bY=\"13\" bC=\"1\" bonus=\"0\"/><brick bN=\"156\" bX=\"2\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"157\" bX=\"3\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"158\" bX=\"4\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"159\" bX=\"5\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"160\" bX=\"6\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"161\" bX=\"7\" bY=\"14\" bC=\"1\" bonus=\"0\"/><brick bN=\"162\" bX=\"8\" bY=\"14\" bC=\"2\" bonus=\"0\"/><brick bN=\"168\" bX=\"3\" bY=\"15\" bC=\"2\" bonus=\"0\"/><brick bN=\"169\" bX=\"4\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"170\" bX=\"5\" bY=\"15\" bC=\"2\" bonus=\"0\"/><brick bN=\"171\" bX=\"6\" bY=\"15\" bC=\"1\" bonus=\"0\"/><brick bN=\"172\" bX=\"7\" bY=\"15\" bC=\"2\" bonus=\"0\"/><brick bN=\"180\" bX=\"4\" bY=\"16\" bC=\"2\" bonus=\"0\"/><brick bN=\"181\" bX=\"5\" bY=\"16\" bC=\"1\" bonus=\"0\"/><brick bN=\"182\" bX=\"6\" bY=\"16\" bC=\"2\" bonus=\"0\"/></level><level lvl_num=\"10\" lvl_Name=\"Space\" lvl_background=\"bg\" lvl_balls=\"3\" ><brick bN=\"4\" bX=\"4\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"5\" bX=\"5\" bY=\"0\" bC=\"3\" bonus=\"0\"/><brick bN=\"6\" bX=\"6\" bY=\"0\" bC=\"1\" bonus=\"0\"/><brick bN=\"12\" bX=\"1\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"15\" bX=\"4\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"16\" bX=\"5\" bY=\"1\" bC=\"3\" bonus=\"0\"/><brick bN=\"17\" bX=\"6\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"20\" bX=\"9\" bY=\"1\" bC=\"1\" bonus=\"0\"/><brick bN=\"24\" bX=\"2\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"25\" bX=\"3\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"26\" bX=\"4\" bY=\"2\" bC=\"3\" bonus=\"0\"/><brick bN=\"27\" bX=\"5\" bY=\"2\" bC=\"6\" bonus=\"0\"/><brick bN=\"28\" bX=\"6\" bY=\"2\" bC=\"3\" bonus=\"0\"/><brick bN=\"29\" bX=\"7\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"30\" bX=\"8\" bY=\"2\" bC=\"1\" bonus=\"0\"/><brick bN=\"34\" bX=\"1\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"35\" bX=\"2\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"36\" bX=\"3\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"38\" bX=\"5\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"40\" bX=\"7\" bY=\"3\" bC=\"3\" bonus=\"0\"/><brick bN=\"41\" bX=\"8\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"42\" bX=\"9\" bY=\"3\" bC=\"1\" bonus=\"0\"/><brick bN=\"45\" bX=\"1\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"46\" bX=\"2\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"47\" bX=\"3\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"49\" bX=\"5\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"51\" bX=\"7\" bY=\"4\" bC=\"3\" bonus=\"0\"/><brick bN=\"52\" bX=\"8\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"53\" bX=\"9\" bY=\"4\" bC=\"1\" bonus=\"0\"/><brick bN=\"56\" bX=\"1\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"57\" bX=\"2\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"60\" bX=\"5\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"63\" bX=\"8\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"64\" bX=\"9\" bY=\"5\" bC=\"1\" bonus=\"0\"/><brick bN=\"67\" bX=\"1\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"68\" bX=\"2\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"71\" bX=\"5\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"74\" bX=\"8\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"75\" bX=\"9\" bY=\"6\" bC=\"1\" bonus=\"0\"/><brick bN=\"78\" bX=\"1\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"79\" bX=\"2\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"82\" bX=\"5\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"85\" bX=\"8\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"86\" bX=\"9\" bY=\"7\" bC=\"1\" bonus=\"0\"/><brick bN=\"90\" bX=\"2\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"91\" bX=\"3\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"93\" bX=\"5\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"95\" bX=\"7\" bY=\"8\" bC=\"1\" bonus=\"0\"/><brick bN=\"96\" bX=\"8\" bY=\"8\" bC=\"2\" bonus=\"0\"/><brick bN=\"102\" bX=\"3\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"103\" bX=\"4\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"104\" bX=\"5\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"105\" bX=\"6\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"106\" bX=\"7\" bY=\"9\" bC=\"1\" bonus=\"0\"/><brick bN=\"114\" bX=\"4\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"115\" bX=\"5\" bY=\"10\" bC=\"5\" bonus=\"0\"/><brick bN=\"116\" bX=\"6\" bY=\"10\" bC=\"1\" bonus=\"0\"/><brick bN=\"126\" bX=\"5\" bY=\"11\" bC=\"1\" bonus=\"0\"/><brick bN=\"137\" bX=\"5\" bY=\"12\" bC=\"1\" bonus=\"0\"/><brick bN=\"148\" bX=\"5\" bY=\"13\" bC=\"2\" bonus=\"0\"/></level></levels>");
   _loc1_.ignoreWhite = true;
   parseXml(_loc1_);
}
function parseXml(sXml)
{
   var _loc2_ = sXml.childNodes;
   var _loc6_ = sXml.childNodes.length;
   var _loc4_;
   sub_node = _loc2_[0].childNodes.length;
   Obj.level[lvl_num] = new Object();
   for(k in _loc2_[0].childNodes[lvl_num].attributes)
   {
      Obj.level[lvl_num][k] = _loc2_[0].childNodes[lvl_num].attributes[k];
   }
   Obj.bricks[lvl_num] = new Object();
   _loc4_ = _loc2_[0].childNodes[lvl_num].childNodes.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc4_)
   {
      Obj.bricks[lvl_num]["brick" + _loc1_] = new Object();
      for(var _loc3_ in _loc2_[0].childNodes[lvl_num].childNodes[_loc1_].attributes)
      {
         Obj.bricks[lvl_num]["brick" + _loc1_][_loc3_] = _loc2_[0].childNodes[lvl_num].childNodes[_loc1_].attributes[_loc3_];
      }
      _loc1_ = _loc1_ + 1;
   }
   createBrick(Obj,_loc4_);
   init(Obj);
}
if(_parent == null || _parent == undefined)
{
   gotoAndStop(1);
}
txtNextLevel = _parent.getMessage("level");
if(txtNextLevel == undefined)
{
   txtNextLevel = "LEVEL";
}
txtVictory = _parent.getMessage("mg_congrat");
if(txtVictory == undefined)
{
   txtVictory = "VICTORY";
}
_quality = "BEST";
var myRight = 765;
var myLeft = 50;
var myTop = 45;
var myBottom = 550;
var kolBlock = 0;
var xx = 13;
var yy = 20;
var brickWidth = 56;
var brickHeight = 17;
var brickXX = 105;
var brickYY = 90;
var arr_brick = [];
var brickH = 0;
var lvl_balls = 3;
var bX = 0;
var bY = 0;
var b_X = 0;
var b_Y = 0;
var nextBX = 0;
var nextBY = 0;
var angBall = 0;
var angBrickMin = 0;
var angBrickMax = 0;
var angBrickMinDN = 0;
var angBrickMaxDN = 0;
var angMinUp = 0;
var angMaxUp = 0;
var angMinDn = 0;
var angMaxDn = 0;
var depth0 = 0;
var depth1 = 20;
var depth2 = depth1 + xx * yy;
var depth3 = depth2 + 100;
var depth4 = depth3 + 100;
var depth5 = depth4 + 1000;
var depth6 = depth5 + 1000;
var menust = 1;
var gamest = 2;
var gamestate = 0;
var score = 0;
var scoreK = 0;
var batWidthDefoult = 132;
var speed = 0;
var batSpeed = 0;
var baseSpeed = 0;
var ang = 0;
var arr_aura = Array();
var tempX = Array();
var tempY = Array();
var ballArray = Array();
var ball_mc;
var gameOver;
var pause_mc;
var balls = 1;
var b = 0;
var rBall = 0;
var q = 0;
var sub_node;
var lvl_num = 0;
var Obj = new Object();
Obj.bricks = new Object();
Obj.level = new Object();
var part = 0;
var launchBallSound = new Sound(soundsHolder_mc);
var gameOverSound = new Sound(soundsHolder_mc);
var victorySound = new Sound(soundsHolder_mc);
var hit_green_pegSound = new Sound(soundsHolder_mc);
var hit_blue_brickSound = new Sound(soundsHolder_mc);
var clickSound = new Sound(soundsHolder_mc);
var hit_powerup_crocSound = new Sound(soundsHolder_mc);
var hit_powerup_leopardSound = new Sound(soundsHolder_mc);
var hit_powerup_zebraSound = new Sound(soundsHolder_mc);
var hit_multiball_brickSound = new Sound(soundsHolder_mc);
var pick_brick_starts_to_moveSound = new Sound(soundsHolder_mc);
var globalSound = new Sound(this);
var gamePaused_bln = 0;
var ispaused = 0;
trace("START");
_parent.gameStart();
startGame();
