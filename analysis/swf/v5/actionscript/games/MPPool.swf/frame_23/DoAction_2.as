function PrevO()
{
   var _loc6_ = getTimer();
   PrevCalculateFinish = false;
   var _loc1_;
   var _loc3_;
   var _loc4_;
   var _loc5_;
   if(sGameMode == "multi")
   {
      _b[1].SaveX = Number(sXpos) / ROUND;
      _b[1].SaveY = Number(sYpos) / ROUND;
      _b[1].SaveX = Math.round(_b[1].SaveX * ROUND) / ROUND;
      _b[1].SaveY = Math.round(_b[1].SaveY * ROUND) / ROUND;
      _b[1].xpos = _b[1].SaveX;
      _b[1].ypos = _b[1].SaveY;
      _b[1].dx = Number(sDX) / ROUND;
      _b[1].dy = Number(sDY) / ROUND;
      _b[1].strength = Number(sPower);
      _b[1].dx = Math.round(_b[1].dx * ROUND) / ROUND;
      _b[1].dy = Math.round(_b[1].dy * ROUND) / ROUND;
      _b[1].strength = Math.round(_b[1].strength * ROUND) / ROUND;
      _b[1]._x = _b[1].SaveX;
      _b[1]._y = _b[1].SaveY;
      EngX = Number(sEngX) / ROUND;
      EngY = Number(sEngY) / ROUND;
      _b[1].SaveY = Number(sYpos) / ROUND;
      _loc1_ = 2;
      while(_loc1_ <= NUMBERBALLS)
      {
         if(!_b[_loc1_].isPocketed)
         {
            _b[_loc1_].SaveX = Math.round(Number(_b[_loc1_].XX));
            _b[_loc1_].SaveY = Math.round(Number(_b[_loc1_].YY));
            _b[_loc1_]._x = _b[_loc1_].SaveX;
            _b[_loc1_]._y = _b[_loc1_].SaveY;
            _loc3_ = _b[_loc1_]._x - CENTER_TABLE_X;
            _loc4_ = _b[_loc1_]._y - CENTER_TABLE_Y;
            _loc5_ = Math.abs(_loc3_) / _loc3_;
            _s[_loc1_]._xscale = _loc5_ * 100 + _loc3_ / 5;
            _s[_loc1_]._x = _b[_loc1_]._x + _loc3_ / 20;
            _s[_loc1_]._y = _b[_loc1_]._y + _loc4_ / 20;
            _s[_loc1_]._rotation = _loc5_ * _loc4_ / 3;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   trace("____________" + oPlayer.getName());
   trace(_b[1].dx + 1);
   trace(_b[1].dy + 1);
   trace(_b[1].strength + 1);
   B0dx = _b[1].dx;
   B0dy = _b[1].dy;
   B0st = _b[1].strength;
   sTRACE = null;
   sTRACE += "CUEBALL:dx=" + B0dx + " dy=" + B0dy + "  strength=" + B0st + "\n";
   var _loc2_ = 1;
   while(_loc2_ <= NUMBERBALLS)
   {
      _b[_loc2_].collide = new Array();
      _b[_loc2_].pocketBall = new Array();
      _b[_loc2_].coord_x = new Array();
      _b[_loc2_].coord_y = new Array();
      _b[_loc2_].__pocket = new Array();
      motionEnd = new Array();
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 1;
   while(_loc2_ <= NUMBERBALLS)
   {
      _b[_loc2_].collide[0] = false;
      _b[_loc2_].pocketBall[0] = false;
      _b[_loc2_].coord_x[0] = _b[_loc2_].SaveX;
      _b[_loc2_].coord_y[0] = _b[_loc2_].SaveY;
      _b[_loc2_].xpos = _b[_loc2_].coord_x[0];
      _b[_loc2_].ypos = _b[_loc2_].coord_y[0];
      _b[_loc2_].pocketBallT = false;
      _loc2_ = _loc2_ + 1;
   }
}
function PrevCalculate(countCalculate, maxFrame)
{
   var _loc11_ = new Array();
   var _loc7_ = new Array();
   var _loc4_ = new Object();
   var _loc8_ = 0;
   var _loc15_;
   PrevCalculateFinish = false;
   _loc15_ = false;
   var _loc2_ = 1;
   var _loc3_;
   var _loc9_;
   var _loc6_;
   var _loc14_;
   var _loc13_;
   while(_loc2_ <= NUMBERBALLS)
   {
      if(!(_b[_loc2_].isPocketed || _b[_loc2_].pocketBallT))
      {
         if(countCalculate)
         {
            _b[_loc2_].collide[countCalculate] = false;
            _b[_loc2_].xpos = _b[_loc2_].coord_x[countCalculate - 1];
            _b[_loc2_].ypos = _b[_loc2_].coord_y[countCalculate - 1];
            if(!_b[_loc2_].strength)
            {
               _b[_loc2_].coord_x[countCalculate] = _b[_loc2_].coord_x[countCalculate - 1];
               _b[_loc2_].coord_y[countCalculate] = _b[_loc2_].coord_y[countCalculate - 1];
            }
            else
            {
               _loc3_ = 1;
               while(_loc3_ <= NUMBERBALLS)
               {
                  if(_loc3_ != _loc2_)
                  {
                     if(!(_b[_loc3_].isPocketed || _b[_loc3_].pocketBallT))
                     {
                        _b[_loc3_].xpos = _b[_loc3_].coord_x[countCalculate - 1];
                        _b[_loc3_].ypos = _b[_loc3_].coord_y[countCalculate - 1];
                        if(!collision[_loc3_][_loc2_])
                        {
                           _loc9_ = mycollision(_b[_loc2_],_b[_loc3_],_b[_loc2_].xpos,_b[_loc2_].ypos,_b[_loc3_].xpos,_b[_loc3_].ypos);
                        }
                        else
                        {
                           _loc9_ = -1;
                        }
                        if(_loc9_ >= 0)
                        {
                           _loc11_[_loc3_] = balls_length;
                           _loc7_[_loc3_] = _loc9_;
                           _b[_loc2_].collide[countCalculate] = true;
                           _b[_loc2_].volum[countCalculate] = _b[_loc2_].strength;
                        }
                     }
                  }
                  _loc3_ = _loc3_ + 1;
               }
               if(_b[_loc2_].collide[countCalculate])
               {
                  do
                  {
                     _loc8_ = _loc8_ + 1;
                     _loc4_.num = _loc11_[_loc8_];
                     _loc4_.numk = _loc7_[_loc8_];
                     _loc4_.ball = _loc8_;
                  }
                  while(!_loc11_[_loc8_]);
                  _loc6_ = 1;
                  while(_loc6_ <= _loc7_.length)
                  {
                     if(_loc7_[_loc6_] < _loc4_.numk)
                     {
                        _loc4_.num = _loc11_[_loc6_];
                        _loc4_.numk = _loc7_[_loc6_];
                        _loc4_.ball = _loc6_;
                     }
                     _loc6_ = _loc6_ + 1;
                  }
                  if(_loc4_.numk >= 0)
                  {
                     _loc14_ = _b[_loc4_.ball];
                     Refraction(_b[_loc2_],_b[_loc4_.ball],_loc4_.numk);
                     _loc13_ = collision_order(_b[_loc2_],_b[_loc4_.ball]);
                     if(_loc13_ == 1)
                     {
                        _b[_loc4_.ball].strength = _b[_loc2_].strength * 0.9;
                        _b[_loc2_].strength *= 0.5;
                        collision[_loc2_][_loc4_.ball] = true;
                     }
                     if(_loc13_ == 2)
                     {
                        _b[_loc4_.ball].strength *= 0.9;
                        _b[_loc2_].strength = _b[_loc4_.ball].strength * 0.5;
                        collision[_loc2_][_loc4_.ball] = true;
                     }
                     if(_loc13_ == 0)
                     {
                        _b[_loc4_.ball].strength *= 0.5;
                        _b[_loc2_].strength *= 0.5;
                        collision[_loc2_][_loc4_.ball] = true;
                     }
                     if(_b[_loc2_] == _b[1])
                     {
                        if(EngX || EngY)
                        {
                           EngVECTOR(_b[1],EngX,EngY);
                        }
                     }
                  }
                  if(!firsttime)
                  {
                     if(!firstcollision)
                     {
                        ball_hitted_first = _b[_loc4_.ball];
                        firstcollision = true;
                     }
                  }
               }
               _loc11_ = new Array();
               _loc7_ = new Array();
               _loc4_.num = null;
               _loc4_.numk = null;
               _loc4_.ball = null;
               _loc8_ = 0;
               if(!_b[_loc2_].collide[countCalculate])
               {
                  _b[_loc2_].xtemp = _b[_loc2_].xpos + _b[_loc2_].dx * _b[_loc2_].strength;
                  _b[_loc2_].ytemp = _b[_loc2_].ypos + _b[_loc2_].dy * _b[_loc2_].strength;
                  _b[_loc2_].strength *= FORCE_FR;
                  EngX *= 0.8;
                  EngY *= 0.8;
                  if(Math.abs(EngX) <= 0.02)
                  {
                     _root.EngX = 0;
                  }
                  if(Math.abs(EngY) <= 0.02)
                  {
                     _root.EngY = 0;
                  }
               }
               if(_b[_loc2_].strength < CONST_INF_VEL)
               {
                  _b[_loc2_].strength = 0;
               }
               if(_b[_loc2_].strength > 0)
               {
                  _loc15_ = true;
               }
               _b[_loc2_].pocketBall[countCalculate] = false;
               table_border(_b[_loc2_],_b[_loc2_].xtemp,_b[_loc2_].ytemp,_b[_loc2_].xpos,_b[_loc2_].ypos);
               if(_pocket_ != null)
               {
                  _b[_loc2_].__pocket[countCalculate] = _pocket_;
                  _b[_loc2_].pocketBall[countCalculate] = true;
                  _b[_loc2_].pocketBallT = true;
                  _b[_loc2_].coord_x[countCalculate] = _pocket_._x;
                  _b[_loc2_].coord_y[countCalculate] = _pocket_._y;
               }
               if(!_b[_loc2_].pocketBall[countCalculate])
               {
                  _b[_loc2_].coord_x[countCalculate] = Math.floor(_b[_loc2_].xtemp * ROUND) / ROUND;
                  _b[_loc2_].coord_y[countCalculate] = Math.floor(_b[_loc2_].ytemp * ROUND) / ROUND;
               }
            }
         }
      }
      _loc2_ = _loc2_ + 1;
   }
   if(!_loc15_ && countCalculate)
   {
      motionEnd[countCalculate] = true;
   }
   var _loc12_ = 1;
   var _loc10_;
   while(_loc12_ <= NUMBERBALLS)
   {
      _loc10_ = 1;
      while(_loc10_ <= NUMBERBALLS)
      {
         collision[_loc12_][_loc10_] = false;
         _loc10_ = _loc10_ + 1;
      }
      _loc12_ = _loc12_ + 1;
   }
   if(countCalculate < maxFrame && !motionEnd[countCalculate] && getTimer() - time < 800)
   {
      countCalculate = countCalculate + 1;
      PrevCalculate(countCalculate,maxFrame);
   }
   else
   {
      FRAMECALC = 0;
      FRAMECALCEND = countCalculate;
      trace("FRAMECALCEND" + FRAMECALCEND);
      PrevCalculateFinish = true;
   }
}
motionEnd = new Array();
