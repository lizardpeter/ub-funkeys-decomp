function StartGame(_timePerShot)
{
   _parent.setChatBubbleCrds({x:315,y:545},{x:485,y:545});
   _parent.gameStart();
   nGameType = 1;
   bottomTable.swapDepths(UtilsClasses.CDepthManager.nBottomTableDepth);
   setGameMode(sGameMode);
   removeMovieClip(mcGameOverMessage);
   _root.table.gotoAndStop(nNumFrameTable);
   _root.CTable.gotoAndStop(nNumFrameColor);
   table._visible = true;
   CTable._visible = true;
   mcTimer.timesRunOut = TimeOVER;
   var _loc7_;
   var _loc4_ = getTimer();
   strCountDown = "05";
   if(nGameType == 0 && sGameMode.toLowerCase() == "single")
   {
      trace("nTimePerShot");
   }
   nTimePerShot = _timePerShot;
   if(nTimePerShot != 0)
   {
      mcTimer._visible = true;
   }
   start_game = true;
   endgame = false;
   Settings();
   white_ball(START_X,START_Y);
   if(sGameMode.toLowerCase() == "single")
   {
      oPlayer.mcAvatar.gotoAndStop(2);
      player0_mc.active = true;
      ALLOWNEWHIT();
      radHead1.inHead.gotoAndStop(2);
      if(nGameType == 0)
      {
      }
      if(nTimePerShot > 0)
      {
         mcTimer.setTimer(nTimePerShot);
         mcTimer.startTimer();
      }
   }
   if(sGameMode.toLowerCase() == "multi")
   {
      this.attachMovie("vector","vector",12611);
      this.attachMovie("english","englishvector",10012);
      _root.vector.cue.InCue.gotoAndStop(nNumFrameCue);
      vector._x = ball1._x;
      vector._y = ball1._y;
      sx0 = vector.cue._x;
      sy0 = vector.cue._y;
      vector._rotation += 180;
      englishvector._x = vector._x;
      englishvector._y = vector._y;
      englishvector._xscale = 0;
      englishvector._rotation = vector._rotation;
      if(oPlayer.isInitiator)
      {
         oPlayer.active = true;
         oPlayer.mcAvatar.gotoAndStop(2);
         ALLOWNEWHIT();
      }
      if(nTimePerShot > 0)
      {
         mcTimer.setTimer(nTimePerShot);
         mcTimer.startTimer();
      }
   }
}
function SetStepRight(id)
{
   trace("SetStepRight");
   this.attachMovie("vector","vector",12611);
   this.attachMovie("english","englishvector",10012);
   _root.vector.cue.InCue.gotoAndStop(nNumFrameCue);
   vector._x = ball1._x;
   vector._y = ball1._y;
   sx0 = vector.cue._x;
   sy0 = vector.cue._y;
   vector._rotation += 180;
   englishvector._x = vector._x;
   englishvector._y = vector._y;
   englishvector._xscale = 0;
   englishvector._rotation = vector._rotation;
   power_mc.innerPower_mc._y = 0;
   var _loc3_;
   if(cGamePlugin.getMyUserId() == id)
   {
      oPlayer.active = true;
      oPartner.active = false;
      oPlayer.mcAvatar.gotoAndStop(2);
      oPartner.mcAvatar.gotoAndStop(1);
      ALLOWNEWHIT();
      forcueball._visible = true;
      radHead1.inHead.gotoAndStop(2);
      radHead2.inHead.gotoAndStop(1);
      if(mes == undefined)
      {
         _loc3_ = "Your turn!\nGO!";
         MessageTurnShow(_loc3_);
      }
   }
   if(cGamePlugin.getMyUserId() != id)
   {
      oPartner.active = true;
      oPlayer.active = false;
      oPartner.mcAvatar.gotoAndStop(2);
      oPlayer.mcAvatar.gotoAndStop(1);
      radHead1.inHead.gotoAndStop(1);
      radHead2.inHead.gotoAndStop(2);
      if(nTimePerShot > 0)
      {
         mcTimer.setTimer(nTimePerShot);
         mcTimer.startTimer();
      }
      if(mes == undefined)
      {
         _loc3_ = "Opponent\'s turn!\nPlease wait.";
         MessageTurnShow(_loc3_);
      }
   }
   tempPocket0 = 0;
   tempPocket1 = 0;
   _SCRATCH = 0;
}
function Settings(Void)
{
   _root.len_pocket0 = 0;
   _root.len_pocket1 = 0;
   _root.x_place_ball = 0;
   _root.y_place_ball = 0;
   scratchflag = false;
   _root.LEN = 0;
   _root.EngX = 0;
   _root.EngY = 0;
   _root.anglespin = 0;
   _root.mdx = -1;
   _root.mdy = 0;
   pocket_choose = null;
   player0_mc.win = false;
   player1_mc.win = false;
   cueballplaceFLAG = true;
   KOEF_STRENGTH = 0;
   _root.cuefinished = false;
   firsttime = true;
   firstcollision = false;
   ballchoosed = false;
   ballchooseFLAG = false;
   ballchoosedend = false;
   var _loc10_ = 1;
   var _loc7_ = 1;
   i = 1;
   while(i < 7)
   {
      p[i] = this.attachMovie("pocket","pocket" + i,3405 + i);
      p[i].__num = i;
      i++;
   }
   p[1]._x = 131;
   p[1]._y = 121;
   p[2]._x = 372;
   p[2]._y = 113;
   p[3]._x = 613;
   p[3]._y = 121;
   p[4]._x = 131;
   p[4]._y = 399;
   p[5]._x = 372;
   p[5]._y = 408;
   p[6]._x = 613;
   p[6]._y = 399;
   _b[1] = this.attachMovie("_b0","ball1",4001);
   _s[1].removeMovieClip();
   _s[1] = this.attachMovie("shadow","shadow1",2500);
   _b[1]._width = 2 * BALLRADIUS;
   _b[1]._height = 2 * BALLRADIUS;
   _b[1].SaveX = START_X;
   _b[1].SaveY = START_Y;
   _b[1]._x = _b[1].SaveX;
   _b[1]._y = _b[1].SaveY;
   _s[1]._x = _b[1]._x;
   _s[1]._y = _b[1]._y;
   var _loc6_ = _s[1]._x - CENTER_TABLE_X;
   var _loc9_ = _s[1]._y - CENTER_TABLE_Y;
   var _loc8_ = Math.abs(_loc6_) / _loc6_;
   _s[1]._xscale = _loc8_ * 100 + _loc6_ / 5;
   _s[1]._x = _b[1]._x + _loc6_ / 20;
   _s[1]._rotation = _loc8_ * _loc9_ / 3;
   _loc7_ = 5;
   s = 5;
   k = 0;
   var i = NUMBERBALLS;
   var _loc5_;
   while(i > 1)
   {
      _loc5_ = i;
      _b[_loc5_] = attachMovie("_b" + (_loc5_ - 1),"ball" + _loc5_,3000 + _loc5_);
      _b[_loc5_]._width = 20;
      _b[_loc5_]._height = 20;
      _s[_loc5_] = attachMovie("shadow","shadow" + _loc5_,2000 + _loc5_);
      frame = randRange(1,100);
      _b[_loc5_].number.gotoAndStop(1);
      _b[_loc5_].strip.gotoAndStop(51);
      ball9.number.gotoAndStop(51);
      i--;
   }
   var _loc4_ = 0;
   while(_loc4_ < aPositions.length)
   {
      _b[aPositions[_loc4_]].SaveX = START_RACK_X + k * (BALLRADIUS + 0.5) * SQRT3;
      _b[aPositions[_loc4_]].SaveY = START_RACK_Y + _loc7_ * (BALLRADIUS + 0.5) * 2 + -1 * k * BALLRADIUS;
      _b[aPositions[_loc4_]]._x = _b[aPositions[_loc4_]].SaveX;
      _b[aPositions[_loc4_]]._y = _b[aPositions[_loc4_]].SaveY;
      _s[aPositions[_loc4_]]._x = _b[aPositions[_loc4_]]._x;
      _s[aPositions[_loc4_]]._y = _b[aPositions[_loc4_]]._y;
      _loc6_ = _s[aPositions[_loc4_]]._x - CENTER_TABLE_X;
      _loc9_ = _s[aPositions[_loc4_]]._y - CENTER_TABLE_Y;
      _loc8_ = Math.abs(_loc6_) / _loc6_;
      _s[aPositions[_loc4_]]._xscale = _loc8_ * 100 + _loc6_ / 5;
      _s[aPositions[_loc4_]]._x = _b[aPositions[_loc4_]]._x + _loc6_ / 20;
      _s[aPositions[_loc4_]]._rotation = _loc8_ * _loc9_ / 3;
      _loc7_ = _loc7_ - 1;
      if(_loc7_ == 0)
      {
         s--;
         _loc7_ = s;
         k--;
      }
      _loc4_ = _loc4_ + 1;
   }
   var _loc3_ = 1;
   while(_loc3_ <= NUMBERBALLS)
   {
      _b[_loc3_].dx = 0;
      _b[_loc3_].dy = 0;
      _b[_loc3_].strength = 0;
      _b[_loc3_].xpos = _b[_loc3_].SaveX;
      _b[_loc3_].ypos = _b[_loc3_].SaveY;
      _b[_loc3_].xtemp = _b[_loc3_].xpos;
      _b[_loc3_].ytemp = _b[_loc3_].ypos;
      _b[_loc3_].number.ax = 0;
      _b[_loc3_].number.ay = 1;
      _b[_loc3_].number.az = 0;
      _b[_loc3_].strip.ax = 1;
      _b[_loc3_].strip.ay = 0;
      _b[_loc3_].strip.az = 0;
      _b[_loc3_].isPocketed = false;
      _b[_loc3_].coord_x = new Array();
      _b[_loc3_].coord_y = new Array();
      _b[_loc3_].collide = new Array();
      _b[_loc3_].pocketBall = new Array();
      _b[_loc3_].volum = new Array();
      _b[_loc3_].__pocket = new Array();
      _loc3_ = _loc3_ + 1;
   }
}
function PressCue(Void)
{
   if(ALLOWNEWHITFlag)
   {
      if(cueballplace)
      {
         CueIsDown = true;
         ENGLISH.Helper.Point_Eng.gotoAndStop(1);
         mousx0 = vector._xmouse;
         mousy0 = vector._ymouse;
         CueIsDown = true;
      }
   }
}
function ReleaseCue(Void)
{
   var _loc10_;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc7_;
   var _loc8_;
   var _loc9_;
   var _loc2_;
   var _loc1_;
   if(CueIsDown && ALLOWNEWHITFlag)
   {
      if(power.strength._xscale > 100 && !isNaN(_b[1].dx) && !isNaN(_b[1].dy) && !isNaN(_b[1].strength) && !isNaN(EngX) && !isNaN(EngY))
      {
         _loc10_ = "<cs bid=\"" + cGamePlugin.getTableId() + "\" cx=\"" + vector.cue._x + "\" a=\"" + vector._rotation + "\" wx=\"" + _b[1].SaveX + "\" wy=\"" + _b[1].SaveY + "\" f=\"" + power.strength._xscale + "\" />";
         cGamePlugin.sendToServer(_loc10_);
         _loc6_ = String(_b[1].dx * ROUND);
         _loc4_ = String(_b[1].dy * ROUND);
         _loc3_ = String(_b[1].SaveX * ROUND);
         _loc5_ = String(_b[1].SaveY * ROUND);
         _loc7_ = String(_b[1].strength);
         _loc8_ = String(EngX * ROUND);
         _loc9_ = String(EngY * ROUND);
         if(oPlayer.active && sGameMode == "multi")
         {
            _loc2_ = "<sp bid=\"" + cGamePlugin.getTableId() + "\" dx=\"" + _loc6_ + "\" dy=\"" + _loc4_ + "\" wx=\"" + _loc3_ + "\" wy=\"" + _loc5_ + "\" f=\"" + _loc7_ + "\"  ex=\"" + _loc8_ + "\"  ey=\"" + _loc9_ + "\"  t=\"" + mcTimer.getTimer() + "\" a=\"" + vector._rotation + "\" cx=\"" + vector.cue._x + "\" p=\"" + String(pocket_choose) + "\">";
            _loc1_ = 1;
            while(_loc1_ <= NUMBERBALLS)
            {
               _b[_loc1_].XX = String(_b[_loc1_].SaveX);
               _b[_loc1_].YY = String(_b[_loc1_].SaveY);
               _loc2_ += "<b x=\"" + _b[_loc1_].XX + "\" y=\"" + _b[_loc1_].YY + "\" j=\"" + _loc1_ + "\" s=\"" + Number(_b[_loc1_].isPocketed) + "\"/>";
               _loc1_ = _loc1_ + 1;
            }
            _loc2_ += "</sp>";
            cGamePlugin.sendToServer(_loc2_);
         }
         else if(oPlayer.active)
         {
            player0_mc.mcAvatar.mcTimer.stopTimer();
            timerStopped = true;
         }
         sDX = _loc6_;
         sDY = _loc4_;
         sPower = _loc7_;
         sXpos = _loc3_;
         sYpos = _loc5_;
         sEngX = _loc8_;
         sEngY = _loc9_;
         vector.cue.gotoAndStop(2);
         ALLOWNEWHITFlag = false;
         vector.cue.onPress = null;
         vector.cue.onRelease = null;
         vector.cue.onReleaseOutside = null;
         vector.cue.useHandCursor = false;
      }
      else
      {
         ENGLISH.Helper.Point_Eng.gotoAndStop(2);
         vector.cue._x = sx0;
         power.strength._xscale = 0;
         englishvector._xscale = 0;
      }
   }
   CueIsDown = false;
}
function PressCueBall(Void)
{
   if(choose_pocket)
   {
      return undefined;
   }
   if(ALLOWNEWHITFlag)
   {
      CueBallIsDown = true;
   }
}
function VisualCueRotation(rot, cbX, cbY, force, cuepos)
{
   removeMovieClip(mes);
   _b[1]._width = 20;
   _b[1]._height = 20;
   _b[1]._alpha = 100;
   _s[1].swapDepths(2500);
   removeMovieClip(forcueball);
   _b[1]._x = cbX;
   _b[1]._y = cbY;
   var _loc1_ = _b[1]._x - CENTER_TABLE_X;
   var _loc2_ = _b[1]._y - CENTER_TABLE_Y;
   var _loc3_ = Math.abs(_loc1_) / _loc1_;
   var _loc6_ = Math.abs(_loc2_) / _loc2_;
   _s[1]._xscale = _loc3_ * 100 + _loc1_ / 5;
   _s[1]._x = _b[1]._x + _loc1_ / 20;
   _s[1]._y = _b[1]._y;
   _s[1]._rotation = _loc3_ * _loc2_ / 3;
   vector._x = cbX;
   vector._y = cbY;
   vector._rotation = rot;
   vector.cue._x = cuepos;
   power.strength._xscale = force;
   var _loc4_ = 0.14307692307692307 * power.strength._xscale;
   power_mc.innerPower_mc._y = - _loc4_;
   if(firsttime)
   {
      table.mcHeadLine._visible = false;
   }
}
function ReleaseCueBall(Void)
{
   if(choose_pocket)
   {
      return undefined;
   }
   var _loc1_;
   var _loc2_;
   var _loc3_;
   var _loc4_;
   if(CueBallIsDown)
   {
      CueBallIsDown = false;
      if(!cueballplace && !intersection(_b[1]))
      {
         cueballplace = true;
         _b[1]._width -= 5;
         _b[1]._height -= 5;
         _b[1]._alpha = 100;
         _b[1].SaveX = Math.floor(_b[1].SaveX);
         _b[1].SaveY = Math.floor(_b[1].SaveY);
         _s[1].swapDepths(2500);
         _loc1_ = _b[1]._x - CENTER_TABLE_X;
         _loc2_ = _b[1]._y - CENTER_TABLE_Y;
         _loc3_ = Math.abs(_loc1_) / _loc1_;
         _loc4_ = Math.abs(_loc2_) / _loc2_;
         _s[1]._xscale = _loc3_ * 100 + _loc1_ / 5;
         _s[1]._x = _b[1]._x + _loc1_ / 20;
         _s[1]._y = _b[1]._y;
         _s[1]._rotation = _loc3_ * _loc2_ / 3;
         removeMovieClip(forcueball);
         ENGLISH.Helper.Point_Eng.gotoAndStop(2);
         vector.cue.onPress = PressCue;
         vector.cue.onRelease = ReleaseCue;
         vector.cue.onReleaseOutside = ReleaseCue;
         vector.cue.useHandCursor = false;
         _b[1].onPress = null;
         _b[1].onRelease = null;
         _b[1].onReleaseOutside = null;
      }
      if(firsttime)
      {
         table.mcHeadLine._visible = false;
      }
   }
}
function TimeOVER(Void)
{
   trace("TimeOVER");
   mcTimer.stopTimer();
   if(player0_mc.active)
   {
      GameOver(player1_mc,"TIMEOVER");
   }
   else
   {
      _nPlayerScore += 1000;
      GameOver(player0_mc,"TIMEOVER");
   }
}
function SetPartnerHit(DX, DY, XPOS, YPOS, POWER, ENGLISH_X, ENGLISH_Y, TIMER, CUEROT, CUEX, POCKET)
{
   var i = 2;
   while(i <= NUMBERBALLS)
   {
      _b[i].XX = Math.round(parseFloat(_b[i].XX));
      _b[i].YY = Math.round(parseFloat(_b[i].YY));
      if(_b[i].SaveX != _b[i].XX)
      {
         trace("ERROR" + _b[i].SaveX + "!=" + _b[i].XX);
      }
      if(_b[i].SaveY != _b[i].YY)
      {
         trace("ERROR" + _b[i].SaveY + "!=" + _b[i].YY);
      }
      i++;
   }
   removeMovieClip(mes);
   sDX = DX;
   sDY = DY;
   sPower = POWER;
   sXpos = XPOS;
   sYpos = YPOS;
   sEngX = ENGLISH_X;
   sEngY = ENGLISH_Y;
   PChoose = eval(POCKET);
   pocket_choose = PChoose;
   if(POCKET != "null")
   {
      PChoose.attachMovie("pocketch","pocketch",3);
      PChoose.pocketch.gotoAndStop(PChoose.__num);
   }
   cueballplace = true;
   ball1._width = 20;
   ball1._height = 20;
   ball1._alpha = 100;
   shadow1.swapDepths(2500);
   removeMovieClip(forcueball);
   EngX = ENGLISH_X;
   EngY = ENGLISH_Y;
   vector._rotation = Number(CUEROT);
   if(!firsttime)
   {
      power.strength._xscale = POWER * 10 * 5;
   }
   else
   {
      power.strength._xscale = 50 * POWER / 1.5;
   }
   var power_mcHeight = 0.14307692307692307 * power.strength._xscale;
   power_mc.innerPower_mc._y = - power_mcHeight;
   englishvector._x = vector._x;
   englishvector._y = vector._y;
   englishvector._xscale = 0;
   englishvector._rotation = vector._rotation;
   vector.cue.useHandCursor = false;
   englishvector._rotation = vector._rotation;
   vector.cue.useHandCursor = false;
   vector.cue._x = Number(CUEX);
   vector.cue.gotoAndStop(2);
   if(TIMER > 0)
   {
      mcTimer.startTimerAt(TIMER);
      mcTimer.stopTimer();
   }
}
function clearTurn()
{
   _b[1].onPress = null;
   _b[1].onRelease = null;
   _b[1].onReleaseOutside = null;
   scratchflag = false;
   mcTimer.stopTimer();
   removeMovieClip(arrowD);
   removeMovieClip(ring);
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   ball_hitted_first = null;
   MOTIONEND = true;
   removeMovieClip(vector);
   removeMovieClip(englishvector);
}
function hit_done()
{
   FIX = false;
   scratchflag = false;
   mcTimer.stopTimer();
   removeMovieClip(arrowD);
   removeMovieClip(ring);
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   if(!MyApp._oGameManager._bSound)
   {
   }
   ball_hitted_first = null;
   HITDONE = true;
   MOTIONEND = false;
   removeMovieClip(vector);
   removeMovieClip(englishvector);
}
function botChoosePlaceCueBall(sx, sy)
{
   _b[1]._x = sx;
   _b[1]._y = sy;
   if(intersection(ball1))
   {
      botChoosePlaceCueBall(randRange(TABLE_BORDER_LEFT + 30,TABLE_BORDER_RIGHT - 30),randRange(TABLE_BORDER_UP + 30,TABLE_BORDER_DOWN - 30));
   }
}
function botshootS(Void)
{
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   if(len_pocket0 >= 7)
   {
      if(player1_mc.ball == 0)
      {
         player1_mc.call_hit = true;
         ChoosePocket();
         bot_call_hit = true;
      }
   }
   if(len_pocket1 >= 7)
   {
      if(player1_mc.ball == 1)
      {
         player1_mc.call_hit = true;
         ChoosePocket();
         bot_call_hit = true;
      }
   }
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   var _loc6_ = new Array();
   var _loc27_ = new Array(6);
   var _loc26_ = 0;
   var _loc25_ = 0;
   var _loc5_ = 0;
   var _loc4_ = new Array();
   var _loc11_ = new Object();
   if(bot_call_hit)
   {
      tmpPocketNo = choosePocketToShoot(_b[9],ball1);
      f_pock = this["pocket" + tmpPocketNo];
      removeMovieClip(choose_pocket);
      f_pock.attachMovie("pocketch","pocketch",3);
      f_pock.pocketch.gotoAndStop(tmpPocketNo);
      pocket_choose = f_pock;
      _root.vector._visible = true;
      _root.englishvector._visible = true;
   }
   var _loc13_;
   var _loc14_;
   var _loc19_;
   var _loc30_;
   if(!cueballplace)
   {
      botChoosePlaceCueBall(ball1._x,ball1._y);
      vector._x = ball1._x;
      vector._y = ball1._y;
      englishvector._x = vector._x;
      englishvector._y = vector._y;
      vector.cuex = vector.cue._x;
      cueballplace = true;
      ball1._width -= 5;
      ball1._height -= 5;
      ball1._alpha = 100;
      _s[1].swapDepths(2500);
      _loc13_ = _b[1]._x - CENTER_TABLE_X;
      _loc14_ = _b[1]._y - CENTER_TABLE_Y;
      _loc19_ = Math.abs(_loc13_) / _loc13_;
      _loc30_ = Math.abs(_loc14_) / _loc14_;
      _s[1]._xscale = _loc19_ * 100 + _loc13_ / 5;
      _s[1]._x = _b[1]._x + _loc13_ / 20;
      _s[1]._y = _b[1]._y;
      _s[1]._rotation = _loc19_ * _loc14_ / 3;
      removeMovieClip(forcueball);
   }
   var _loc29_;
   var _loc28_;
   var _loc16_;
   var _loc15_;
   var _loc17_;
   var _loc23_;
   var _loc22_;
   var _loc21_;
   var _loc20_;
   if(bot_call_hit)
   {
      _loc29_ = f_pock._x - ball1._x;
      _loc28_ = f_pock._y - ball1._y;
      _loc16_ = f_pock._x - ball9._x;
      _loc15_ = f_pock._y - ball9._y;
      _loc17_ = Math.sqrt(_loc16_ * _loc16_ + _loc15_ * _loc15_);
      _loc23_ = (- _loc16_) / _loc17_;
      _loc22_ = (- _loc15_) / _loc17_;
      _loc21_ = _loc23_ * 20;
      _loc20_ = _loc22_ * 20;
      mx2 = ball9._x + _loc21_;
      my2 = - ball9._y - _loc20_;
   }
   mx1 = ball1._x;
   my1 = - ball1._y;
   var _loc8_;
   var _loc10_;
   var _loc9_;
   var _loc12_;
   var _loc7_;
   if(!bot_call_hit)
   {
      if(!shootAnyBall)
      {
         _loc8_ = 2;
         for(; _loc8_ <= NUMBERBALLS; _loc8_ = _loc8_ + 1)
         {
            f_ball = _b[_loc8_];
            if(!f_ball.isPocketed)
            {
               if(!f_ball.intercest)
               {
                  if(ballchoosed)
                  {
                     if(f_ball.vid != player0_mc.ball && player0_mc.active)
                     {
                        continue;
                     }
                     if(f_ball.vid != player1_mc.ball && player1_mc.active)
                     {
                        continue;
                     }
                  }
                  else if(_loc8_ == 9)
                  {
                     continue;
                  }
                  _loc4_[_loc5_] = f_ball;
                  _loc10_ = f_ball._x - _b[1]._x;
                  _loc9_ = f_ball._y - _b[1]._y;
                  _loc12_ = _loc10_ * _loc10_ + _loc9_ * _loc9_;
                  _loc6_[_loc5_] = _loc12_;
                  _loc4_[_loc5_].len = _loc6_[_loc5_];
                  _loc5_ = _loc5_ + 1;
               }
            }
         }
         if(_loc4_.length == 1)
         {
            shootAnyBall = true;
         }
         _loc6_.sort(Array.NUMERIC);
         _loc7_ = 0;
         while(_loc7_ <= _loc4_.length)
         {
            if(_loc4_[_loc7_].len == _loc6_[0])
            {
               _loc11_ = _loc4_[_loc7_];
            }
            _loc7_ = _loc7_ + 1;
         }
         mx2 = _loc11_._x;
         my2 = - _loc11_._y;
      }
      else
      {
         _loc8_ = 2;
         while(_loc8_ <= NUMBERBALLS)
         {
            f_ball = _b[_loc8_];
            if(!f_ball.isPocketed)
            {
               if(f_ball.ballToBallClear)
               {
                  _loc4_[_loc5_] = f_ball;
                  _loc10_ = f_ball._x - _b[1]._x;
                  _loc9_ = f_ball._y - _b[1]._y;
                  _loc12_ = _loc10_ * _loc10_ + _loc9_ * _loc9_;
                  _loc6_[_loc5_] = _loc12_;
                  _loc4_[_loc5_].len = _loc6_[_loc5_];
                  _loc5_ = _loc5_ + 1;
               }
            }
            _loc8_ = _loc8_ + 1;
         }
         _loc6_.sort(Array.NUMERIC);
         _loc7_ = 0;
         while(_loc7_ <= _loc4_.length)
         {
            if(_loc4_[_loc7_].len == _loc6_[0])
            {
               _loc11_ = _loc4_[_loc7_];
            }
            _loc7_ = _loc7_ + 1;
         }
         mx2 = _loc11_._x;
         my2 = - _loc11_._y;
         ballToBallClearNum = 0;
      }
   }
   var _loc24_ = choosePocketToShoot(_loc11_,ball1);
   _root.mdx = mx2 - mx1;
   _root.mdy = my2 - my1;
   napravlenie = Math.atan(_root.mdy / _root.mdx);
   vector._rotation = (- napravlenie) * CONST_TO_GRAD - 180;
   if(_root.mdx < 0)
   {
      vector._rotation -= 180;
   }
   englishvector._rotation = vector._rotation;
   var _loc18_;
   if(power.strength._xscale < 1300)
   {
      _loc18_ = randRange(100,110);
      vector.cue._x += _loc18_;
      power.strength._xscale += _loc18_ * 10;
      if(power.strength._xscale > 1300)
      {
         power.strength._xscale = 1300;
      }
   }
   lengthvect = Math.sqrt(_root.mdy * _root.mdy + _root.mdx * _root.mdx);
   dx = _root.mdx / lengthvect;
   dy = _root.mdy / lengthvect;
   _b[1].dx = dx;
   _b[1].dy = - dy;
   _b[1].dx = Math.floor(_b[1].dx * ROUND) / ROUND;
   _b[1].dy = Math.floor(_b[1].dy * ROUND) / ROUND;
   if(!firsttime)
   {
      _b[1].strength = Math.floor(power.strength._xscale / 10 / 4);
   }
   else
   {
      _b[1].strength = Math.floor(1.5 * power.strength._xscale / 10 / 4);
   }
   setHitDirection(_b[1].dx,_b[1].dy,_b[1].strength);
   if(!bot_call_hit)
   {
      correctBotShootDirection(_loc24_,_loc11_);
   }
   else
   {
      _global.setTimeout(this,"makeBotShoot",2000);
   }
}
function choosePocketToShoot(_ballTmp, _whiteBallTmp)
{
   var _loc3_;
   if(_whiteBallTmp._y < _ballTmp._y)
   {
      if(_whiteBallTmp._x <= _ballTmp._x)
      {
         if(_whiteBallTmp._x <= CENTER_TABLE_X && _ballTmp._x <= CENTER_TABLE_X)
         {
            _loc3_ = 5;
         }
         else
         {
            _loc3_ = 6;
         }
      }
      if(_whiteBallTmp._x > _ballTmp._x)
      {
         if(_whiteBallTmp._x >= CENTER_TABLE_X && _ballTmp._x >= CENTER_TABLE_X)
         {
            _loc3_ = 5;
         }
         else
         {
            _loc3_ = 4;
         }
      }
   }
   if(_whiteBallTmp._y >= _ballTmp._y)
   {
      if(_whiteBallTmp._x <= _ballTmp._x)
      {
         if(_whiteBallTmp._x <= CENTER_TABLE_X && _ballTmp._x <= CENTER_TABLE_X)
         {
            _loc3_ = 2;
         }
         else
         {
            _loc3_ = 3;
         }
      }
      if(_whiteBallTmp._x > _ballTmp._x)
      {
         if(_whiteBallTmp._x >= CENTER_TABLE_X && _ballTmp._x >= CENTER_TABLE_X)
         {
            _loc3_ = 2;
         }
         else
         {
            _loc3_ = 1;
         }
      }
   }
   return _loc3_;
}
function correctBotShootDirection(pocketToShoot, findBall)
{
   var _loc10_ = {};
   var _loc17_ = ball1._x - findBall._x;
   var _loc20_ = ball1._y - findBall._y;
   if(_loc17_ == 0)
   {
      _loc17_ = 0.0001;
   }
   _loc10_.ang = Math.atan2(_loc20_,_loc17_);
   _loc10_.Yinters = 0;
   var _loc26_ = Math.sqrt(_loc17_ * _loc17_ + _loc20_ * _loc20_);
   var _loc22_ = Math.floor(_loc26_ / BALLRADIUS);
   var _loc4_ = 2;
   var _loc8_;
   var _loc9_;
   var _loc13_;
   var _loc12_;
   var _loc6_;
   while(_loc4_ < _loc22_ - 1)
   {
      _loc8_ = Math.abs(BALLRADIUS * _loc4_ * Math.cos(_loc10_.ang));
      _loc9_ = Math.abs(BALLRADIUS * _loc4_ * Math.sin(_loc10_.ang));
      _loc13_ = _loc17_ <= 0 ? ball1._x + _loc8_ : ball1._x - _loc8_;
      _loc12_ = _loc20_ < 0 ? ball1._y + _loc9_ : ball1._y - _loc9_;
      _loc6_ = {};
      _loc6_._x = _loc13_;
      _loc6_._y = _loc12_;
      if(intersection(_loc6_) && !shootAnyBall)
      {
         findBall.intercest = true;
         botshootS();
         return undefined;
      }
      if(intersection(_loc6_) && shootAnyBall && ballToBallClearNum > 0)
      {
         botshootS();
         return undefined;
      }
      _loc4_ = _loc4_ + 1;
   }
   findBall.ballToBallClear = true;
   ballToBallClearNum++;
   var _loc11_ = {};
   var _loc16_ = _root["pocketBot" + pocketToShoot]._x - findBall._x;
   var _loc19_ = _root["pocketBot" + pocketToShoot]._y - findBall._y;
   if(_loc16_ == 0)
   {
      _loc16_ = 0.0001;
   }
   _loc11_.ang = Math.atan2(_loc19_,_loc16_);
   _loc11_.Yinters = 0;
   var _loc30_ = Math.sqrt(_loc16_ * _loc16_ + _loc19_ * _loc19_);
   var _loc23_ = Math.floor(_loc30_ / BALLRADIUS);
   _loc4_ = 2;
   while(_loc4_ < _loc23_ - 1)
   {
      _loc8_ = Math.abs(BALLRADIUS * _loc4_ * Math.cos(_loc11_.ang));
      _loc9_ = Math.abs(BALLRADIUS * _loc4_ * Math.sin(_loc11_.ang));
      _loc13_ = _loc16_ <= 0 ? _root["pocketBot" + pocketToShoot]._x + _loc8_ : _root["pocketBot" + pocketToShoot]._x - _loc8_;
      _loc12_ = _loc19_ < 0 ? _root["pocketBot" + pocketToShoot]._y + _loc9_ : _root["pocketBot" + pocketToShoot]._y - _loc9_;
      _loc6_ = {};
      _loc6_._x = _loc13_;
      _loc6_._y = _loc12_;
      if(intersection(_loc6_) && !shootAnyBall)
      {
         findBall.intercest = true;
         botshootS();
         return undefined;
      }
      _loc4_ = _loc4_ + 1;
   }
   var _loc29_ = (_loc11_.Yinters - _loc10_.Yinters) / (_loc10_.ang - _loc11_.ang);
   var _loc31_ = _loc10_.ang * _loc29_ + _loc10_.Yinters;
   var _loc24_ = 20 * Math.cos(_loc11_.ang);
   var _loc25_ = 20 * Math.sin(_loc11_.ang);
   _loc24_ = Math.abs(_loc24_);
   _loc25_ = Math.abs(_loc25_);
   if(!newLineHasIntersection)
   {
      mx2BeforeCorrection = mx2;
      my2BeforeCorrection = my2;
      mx2 += _root["pocketBot" + pocketToShoot]._x - findBall._x <= 0 ? _loc24_ : - _loc24_;
      my2 += _root["pocketBot" + pocketToShoot]._y - findBall._y >= 0 ? _loc25_ : - _loc25_;
   }
   else
   {
      mx2 = mx2BeforeCorrection;
      my2 = my2BeforeCorrection;
   }
   _root.mdx = mx2 - mx1;
   _root.mdy = my2 - my1;
   napravlenie = Math.atan(_root.mdy / _root.mdx);
   vector._rotation = (- napravlenie) * CONST_TO_GRAD - 180;
   if(_root.mdx < 0)
   {
      vector._rotation -= 180;
   }
   englishvector._rotation = vector._rotation;
   var _loc27_;
   if(power.strength._xscale < 1300)
   {
      _loc27_ = randRange(100,110);
      vector.cue._x += _loc27_;
      power.strength._xscale += _loc27_ * 10;
      if(power.strength._xscale > 1300)
      {
         power.strength._xscale = 1300;
      }
   }
   lengthvect = Math.sqrt(_root.mdy * _root.mdy + _root.mdx * _root.mdx);
   dx = _root.mdx / lengthvect;
   dy = _root.mdy / lengthvect;
   _b[1].dx = dx;
   _b[1].dy = - dy;
   _b[1].dx = Math.floor(_b[1].dx * ROUND) / ROUND;
   _b[1].dy = Math.floor(_b[1].dy * ROUND) / ROUND;
   if(!firsttime)
   {
      _b[1].strength = Math.floor(power.strength._xscale / 10 / 4);
   }
   else
   {
      _b[1].strength = Math.floor(1.5 * power.strength._xscale / 10 / 4);
   }
   setHitDirection(_b[1].dx,_b[1].dy,_b[1].strength);
   var _loc14_;
   var _loc15_;
   var _loc18_;
   var _loc28_;
   var _loc21_;
   if(!newLineHasIntersection)
   {
      trace("finding new intersection");
      _loc14_ = {};
      _loc15_ = ball1._x - mx2;
      _loc18_ = ball1._y + my2;
      if(_loc15_ == 0)
      {
         _loc15_ = 0.0001;
      }
      _loc14_.ang = Math.atan2(_loc18_,_loc15_);
      _loc14_.Yinters = 0;
      _loc28_ = Math.sqrt(_loc15_ * _loc15_ + _loc18_ * _loc18_);
      _loc21_ = Math.floor(_loc28_ / BALLRADIUS);
      trace("findBall._x " + findBall._x);
      trace("mx2 " + mx2);
      trace("findBall._y " + findBall._y);
      trace("my2 " + my2);
      trace("lineDistance " + _loc26_);
      trace("lineDistance2 " + _loc28_);
      trace("noOfPoints2 " + _loc21_);
      _loc4_ = 2;
      while(_loc4_ < _loc21_ - 1)
      {
         _loc8_ = Math.abs(BALLRADIUS * _loc4_ * Math.cos(_loc14_.ang));
         _loc9_ = Math.abs(BALLRADIUS * _loc4_ * Math.sin(_loc14_.ang));
         _loc13_ = _loc15_ <= 0 ? ball1._x + _loc8_ : ball1._x - _loc8_;
         _loc12_ = _loc18_ < 0 ? ball1._y + _loc9_ : ball1._y - _loc9_;
         _loc6_ = {};
         _loc6_._x = _loc13_;
         _loc6_._y = _loc12_;
         if(intersection(_loc6_))
         {
            newLineHasIntersection = true;
            correctBotShootDirection(pocketToShoot,findBall);
            return undefined;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   _global.setTimeout(this,"makeBotShoot",2000);
}
function makeBotShoot()
{
   player1_mc.mcAvatar.mcTimer.stopTimer();
   timerStopped = true;
   messageBotIsShowing = false;
   vector.cue.gotoAndStop(2);
   var _loc1_ = 2;
   while(_loc1_ <= NUMBERBALLS)
   {
      if(!_b[_loc1_].isPocketed)
      {
         _b[_loc1_].intercest = false;
         _b[_loc1_].ballToBallClear = false;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function botshoot(Void)
{
   messageBotIsShowing = true;
   attachMovie("messageBot","mesB",60000);
   mesB._x = 400;
   mesB._y = 300;
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   ballToBallClearNum = 0;
   shootAnyBall = false;
   newLineHasIntersection = false;
}
function Refraction(b1, b2, nCol)
{
   sTRACE += "DOREF " + b1 + "  " + b2 + " " + "x1=" + String(b1.dx) + " y1=" + String(b1.dy) + "  x2=" + String(b2.dx) + " y2=" + String(b2.dy) + "\n";
   b1.xtemp = b1.xpos + b1.dx * nCol;
   b1.ytemp = b1.ypos + b1.dy * nCol;
   b1.xtemp = Math.floor(b1.xtemp * ROUND) / ROUND;
   b1.ytemp = Math.floor(b1.ytemp * ROUND) / ROUND;
   var _loc4_ = (b2.xpos - b1.xtemp) / (2 * BALLRADIUS);
   var _loc3_ = (b2.ypos - b1.ytemp) / (2 * BALLRADIUS);
   var _loc11_ = b1.dx * _loc4_ + b1.dy * _loc3_;
   var _loc16_ = b2.dx * (- _loc4_) + b2.dy * (- _loc3_);
   var _loc15_ = _loc11_ * _loc4_;
   var _loc14_ = _loc11_ * _loc3_;
   var _loc18_ = b1.dx - _loc15_;
   var _loc17_ = b1.dy - _loc14_;
   var _loc13_ = _loc16_ * (- _loc4_);
   var _loc12_ = _loc16_ * (- _loc3_);
   var _loc20_ = b2.dx - _loc13_;
   var _loc19_ = b2.dy - _loc12_;
   var _loc10_ = _loc18_ + _loc13_;
   var _loc9_ = _loc17_ + _loc12_;
   var _loc6_ = Math.sqrt(_loc10_ * _loc10_ + _loc9_ * _loc9_);
   if(_loc6_ == 0)
   {
      _loc6_ = 1;
   }
   var _loc8_ = _loc20_ + _loc15_;
   var _loc7_ = _loc19_ + _loc14_;
   var _loc5_ = Math.sqrt(_loc8_ * _loc8_ + _loc7_ * _loc7_);
   if(_loc5_ == 0)
   {
      _loc5_ = 1;
   }
   b1.dx = Math.floor(_loc10_ / _loc6_ * ROUND) / ROUND;
   b1.dy = Math.floor(_loc9_ / _loc6_ * ROUND) / ROUND;
   b2.dx = Math.floor(_loc8_ / _loc5_ * ROUND) / ROUND;
   b2.dy = Math.floor(_loc7_ / _loc5_ * ROUND) / ROUND;
   sTRACE += "REF " + b1 + "  " + b2 + " " + " x1=" + String(b1.dx) + " y1=" + String(b1.dy) + "  x2=" + String(b2.dx) + " y2=" + String(b2.dy) + "\n";
}
function mycollision(obj1, obj2, x1, y1, x2, y2)
{
   var _loc3_ = (x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1);
   var _loc1_ = obj1.dx * (x2 - x1) + obj1.dy * (y2 - y1);
   var _loc2_;
   var _loc5_;
   if(_loc1_ >= 0)
   {
      balls_length = Math.sqrt(_loc3_);
      _loc2_ = _loc3_ - _loc1_ * _loc1_;
      if(_loc2_ < BALLDIAMETR2)
      {
         _loc5_ = Math.sqrt(BALLDIAMETR2 - _loc2_);
         k1 = _loc1_ - _loc5_;
         if(k1 > 1)
         {
            _loc1_ = k1;
         }
         else
         {
            _loc1_ = 0;
         }
         if(_loc1_ > obj1.strength)
         {
            return -1;
         }
         return Math.floor(_loc1_);
      }
   }
   return -1;
}
function table_border(obj, xx, yy, xx0, yy0)
{
   _pocket_ = null;
   var _loc7_ = false;
   var _loc5_ = false;
   var _loc8_ = false;
   var _loc6_ = false;
   var _loc17_;
   var _loc15_;
   var _loc16_;
   var _loc14_;
   var _loc10_ = obj.dx;
   var _loc9_ = obj.dy;
   var _loc11_ = 0;
   var _loc2_ = 0;
   if(yy <= TABLE_BORDER_UP)
   {
      _loc7_ = true;
   }
   if(yy >= TABLE_BORDER_DOWN)
   {
      _loc5_ = true;
   }
   if(xx <= TABLE_BORDER_LEFT)
   {
      _loc8_ = true;
   }
   if(xx >= TABLE_BORDER_RIGHT)
   {
      _loc6_ = true;
   }
   if(_loc7_)
   {
      obj.ytemp = TABLE_BORDER_UP;
      if(obj.dy)
      {
         obj.xtemp = (obj.ytemp - yy0) * obj.dx * 100000 / (obj.dy * 100000) + xx0;
      }
      else
      {
         obj.xtemp = xx0;
         obj.xtemp = Math.round(obj.xtemp * 1000) / 1000;
      }
      obj.dy *= -1;
      if(obj.xtemp < 150)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket1;
         }
         return 1;
      }
      if(obj.xtemp > 350 && obj.xtemp < 385)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket2;
         }
         return 1;
      }
      if(obj.xtemp > 590)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket3;
         }
         return 1;
      }
      if(obj == ball1)
      {
         EngVECTOR(_b[1],EngX,EngY);
      }
      obj.strength *= 0.9;
      return 0;
   }
   if(_loc5_)
   {
      obj.ytemp = TABLE_BORDER_DOWN;
      if(obj.dy)
      {
         obj.xtemp = (obj.ytemp - yy0) * obj.dx * 100000 / (obj.dy * 100000) + xx0;
      }
      else
      {
         obj.xtemp = xx0;
      }
      obj.xtemp = Math.round(obj.xtemp * 1000) / 1000;
      obj.dy *= -1;
      if(obj.xtemp < 150)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket4;
         }
         return 1;
      }
      if(obj.xtemp > 350 && obj.xtemp < 385)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket5;
         }
         return 1;
      }
      if(obj.xtemp > 590)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket6;
         }
         return 1;
      }
      if(obj == ball1)
      {
         EngVECTOR(_b[1],EngX,EngY);
      }
      obj.strength *= 0.9;
      return 0;
   }
   if(_loc8_)
   {
      obj.xtemp = TABLE_BORDER_LEFT;
      if(obj.dx)
      {
         obj.ytemp = (obj.xtemp - xx0) * obj.dy * 100000 / (obj.dx * 100000) + yy0;
      }
      else
      {
         obj.ytemp = yy0;
      }
      obj.ytemp = Math.round(obj.ytemp * 1000) / 1000;
      obj.dx *= -1;
      if(obj.ytemp < 140)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket1;
         }
         return 1;
      }
      if(obj.ytemp > 395)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket4;
         }
         return 1;
      }
      if(obj == ball1)
      {
         EngVECTOR(_b[1],EngX,EngY);
      }
      obj.strength *= 0.9;
      return 0;
   }
   if(_loc6_)
   {
      obj.xtemp = TABLE_BORDER_RIGHT;
      if(obj.dx)
      {
         obj.ytemp = (obj.xtemp - xx0) * obj.dy * 100000 / (obj.dx * 100000) + yy0;
      }
      else
      {
         obj.ytemp = yy0;
      }
      obj.ytemp = Math.round(obj.ytemp * 1000) / 1000;
      obj.dx *= -1;
      if(obj.ytemp < 140)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket3;
         }
         return 1;
      }
      if(obj.ytemp > 395)
      {
         if(obj.strength > _loc2_)
         {
            _pocket_ = pocket6;
         }
         return 1;
      }
      if(obj == ball1)
      {
         EngVECTOR(_b[1],EngX,EngY);
      }
      obj.strength *= 0.9;
      return 0;
   }
   return -1;
}
function EngVECTOR(OBJ, EX, EY)
{
   trace("EngVECTOR" + EX + "|" + EY);
   OBJ.dx += EX;
   OBJ.dy += EY;
   var _loc2_ = Math.sqrt(OBJ.dx * OBJ.dx + OBJ.dy * OBJ.dy);
   OBJ.dx /= _loc2_;
   OBJ.dy /= _loc2_;
   OBJ.dx = Math.floor(OBJ.dx * ROUND) / ROUND;
   OBJ.dy = Math.floor(OBJ.dy * ROUND) / ROUND;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function rotate(dx, dy, angle, mcBall, numFrame)
{
   ct = dy;
   st = dx;
   x1 = mcBall.ax * ct - mcBall.ay * st;
   y1 = mcBall.ax * st + mcBall.ay * ct;
   z1 = mcBall.az;
   ca = Math.cos(angle);
   sa = Math.sin(angle);
   x2 = x1;
   y2 = y1 * ca - z1 * sa;
   z2 = y1 * sa + z1 * ca;
   x3 = x2 * ct + y2 * st;
   y3 = (- x2) * st + y2 * ct;
   z3 = z2;
   mcBall.ax = x3;
   mcBall.ay = y3;
   mcBall.az = z3;
   ba = Math.asin(z3);
   nangleup = Math.atan(x3 / y3);
   if(y3 < 0)
   {
      nangleup += 3.141592653589793;
   }
   mcBall.angleup = nangleup;
   kadr = 101 - int(0.5611111111111111 * ba * CONST_TO_GRAD) + numFrame;
   if(kadr > 101)
   {
      kadr -= 101;
   }
   mcBall.gotoAndStop(kadr);
   mcBall._rotation = nangleup * CONST_TO_GRAD;
   if(mcBall._parent.vid == 1)
   {
      mcBall.num.n._rotation = mcBall._parent.strip._rotation - mcBall._rotation;
   }
   if(mcBall._parent.vid == 0 || mcBall._parent.vid == 8)
   {
      mcBall.num.n._rotation = - mcBall._rotation;
   }
}
function ballchoose(obj)
{
   trace("ballchoose");
   if(obj.vid == 0)
   {
      trace(player0_mc.active + "::" + player1_mc.active);
      if(player0_mc.active)
      {
         player0_mc.ball = 0;
         player1_mc.ball = 1;
         table.attachMovie("ChooseBall","ChooseBall0",20);
         table.attachMovie("ChooseBall","ChooseBall1",30);
         table.ChooseBall1.gotoAndStop(2);
         table.ChooseBall0._x = -2;
         table.ChooseBall0._y = 460;
         table.ChooseBall1._x = 644;
         table.ChooseBall1._y = 460;
      }
      if(player1_mc.active)
      {
         player0_mc.ball = 1;
         player1_mc.ball = 0;
         table.attachMovie("ChooseBall","ChooseBall0",20);
         table.attachMovie("ChooseBall","ChooseBall1",30);
         table.ChooseBall1.gotoAndStop(2);
         table.ChooseBall0._x = 644;
         table.ChooseBall0._y = 460;
         table.ChooseBall1._x = -2;
         table.ChooseBall1._y = 460;
      }
   }
   if(obj.vid == 1)
   {
      trace(player0_mc.active + "::" + player1_mc.active);
      if(player0_mc.active)
      {
         player0_mc.ball = 1;
         player1_mc.ball = 0;
         table.attachMovie("ChooseBall","ChooseBall0",20);
         table.attachMovie("ChooseBall","ChooseBall1",30);
         table.ChooseBall1.gotoAndStop(2);
         table.ChooseBall0._x = 644;
         table.ChooseBall0._y = 460;
         table.ChooseBall1._x = -2;
         table.ChooseBall1._y = 460;
      }
      if(player1_mc.active)
      {
         player0_mc.ball = 0;
         player1_mc.ball = 1;
         table.attachMovie("ChooseBall","ChooseBall0",20);
         table.attachMovie("ChooseBall","ChooseBall1",30);
         table.ChooseBall1.gotoAndStop(2);
         table.ChooseBall0._x = -2;
         table.ChooseBall0._y = 460;
         table.ChooseBall1._x = 644;
         table.ChooseBall1._y = 460;
      }
   }
   table.rad_chosenBallMask.swapDepths(31);
   s;
   if(player0_mc.active)
   {
      player0_mc.score++;
   }
   else
   {
      player1_mc.score++;
   }
   ballchoosed = true;
   MyApp._oGameManager.playersChooseTheBall(player0_mc.ball,player1_mc.ball);
   if(player0_mc.ball == 0)
   {
      player0_mc.tfBalls.text = 7 - len_pocket0;
      player1_mc.tfBalls.text = 7 - len_pocket1;
      if(sGameMode == "single")
      {
         _nPlayerScore = len_pocket0 * 500;
         _nOppScore = len_pocket1 * 500;
      }
   }
   else
   {
      player0_mc.tfBalls.text = 7 - len_pocket1;
      player1_mc.tfBalls.text = 7 - len_pocket0;
      if(sGameMode == "single")
      {
         _nPlayerScore = len_pocket1 * 500;
         _nOppScore = len_pocket0 * 500;
      }
   }
}
function popadanie(obj, pocket)
{
   if(obj != _b[1])
   {
      obj._xscale = 25;
      obj._yscale = 25;
      obj._alpha = 100;
      obj.SaveX = POCKET_START_X + 20 * NumberPock;
      obj.SaveY = POCKET_START_Y;
      obj._x = obj.SaveX;
      obj._y = obj.SaveY;
      obj.dx = -1;
      obj.dy = 0;
      obj.strength = 3;
      NumberPock++;
   }
   else
   {
      obj._x = -2000;
      obj._y = -2000;
   }
   if(obj.vid == 100 && nGameType != 0)
   {
      ball1popal = true;
      if(firsttime)
      {
         if(player0_mc.active && !player0_mc.call_hit)
         {
            GameOver(player1_mc,"CUEBALL POCKETED IN THE BREAK");
         }
         if(player1_mc.active && !player1_mc.call_hit)
         {
            _nPlayerScore += 1000;
            GameOver(player0_mc,"CUEBALL POCKETED IN THE BREAK");
         }
         obj.pocket = null;
         pl_scratch(1);
         return undefined;
      }
      pl_scratch(1);
      trace("whiteBALL");
      obj.pocket = null;
      return undefined;
   }
   if(nGameType == 0 && obj.vid == 100)
   {
      _b[1].SaveX = START_X;
      _b[1].SaveY = START_Y;
      _b[1]._x = _b[1].SaveX;
      _b[1]._y = _b[1].SaveY;
   }
   if(obj.vid == 8 && nGameType != 0)
   {
      blackpopal = true;
      trace(player0_mc.call_hit + "^^" + player1_mc.call_hit);
      if(player0_mc.active && !player0_mc.call_hit)
      {
         GameOver(player1_mc,"EIGHTBALL POCKETED");
         return undefined;
      }
      if(player1_mc.active && !player1_mc.call_hit)
      {
         _nPlayerScore += 1000;
         GameOver(player0_mc,"EIGHTBALL POCKETED");
         return undefined;
      }
      if(player0_mc.call_hit || player1_mc.call_hit)
      {
         if(player0_mc.active && player0_mc.call_hit)
         {
            if(pocket == pocket_choose)
            {
               player0_mc.win = true;
               rightpocket = true;
            }
            else
            {
               GameOver(player1_mc,"EIGHTBALL POCKETED IN OTHER POCKET");
            }
         }
         if(player1_mc.active && player1_mc.call_hit)
         {
            if(pocket == pocket_choose)
            {
               player1_mc.win = true;
               rightpocket = true;
            }
            else
            {
               _nPlayerScore += 1000;
               GameOver(player0_mc,"EIGHTBALL POCKETED IN OTHER POCKET");
            }
         }
      }
      return undefined;
   }
   if(!ballchoosed && !firsttime && nGameType != 0)
   {
      trace(" ballchoosed ");
      ballchoose(obj);
      obj.pocket = null;
      return undefined;
   }
   if(obj.vid == player0_mc.ball && player0_mc.active && !firsttime && ballchooseFLAG)
   {
      player0_mc.oldscore = player0_mc.score;
      player0_mc.score++;
      obj.pocket = null;
      return undefined;
   }
   if(obj.vid != player0_mc.ball && player0_mc.active && !firsttime && ballchooseFLAG)
   {
      pl_scratch(2);
      obj.pocket = null;
      return undefined;
   }
   if(obj.vid == player1_mc.ball && player1_mc.active && !firsttime && ballchooseFLAG)
   {
      player1_mc.oldscore = player1_mc.score;
      player1_mc.score++;
      obj.pocket = null;
      return undefined;
   }
   if(obj.vid != player1_mc.ball && player1_mc.active && !firsttime && ballchooseFLAG)
   {
      pl_scratch(2);
      obj.pocket = null;
      return undefined;
   }
   obj.pocket = null;
}
function white_ball(START_X, START_Y)
{
   var _loc1_;
   var _loc2_;
   var _loc3_;
   if(!endgame)
   {
      ENGLISH.Helper.Point_Eng.gotoAndStop(1);
      _b[1].SaveX = START_X;
      _b[1].SaveY = START_Y;
      _b[1]._x = _b[1].SaveX;
      _b[1]._y = _b[1].SaveY;
      trace("_b[1]._x =" + _b[1]._x + "  " + START_X);
      _b[1].isPocketed = false;
      _b[1].pocketBallT = false;
      _loc1_ = ball1._x - CENTER_TABLE_X;
      _loc2_ = ball1._y - CENTER_TABLE_Y;
      _loc3_ = Math.abs(_loc1_) / _loc1_;
      _s[1]._xscale = _loc3_ * 100 + _loc1_ / 5;
      _s[1]._x = ball1._x + _loc1_ / 7 + _loc1_ / 20;
      _s[1]._y = ball1._y + _loc2_ / 4;
      _s[1]._rotation = _loc3_ * _loc2_ / 3;
      _s[1]._visible = true;
      _b[1]._width = 25;
      _b[1]._height = 25;
      _b[1]._alpha = 70;
      _s[1].swapDepths(3500);
      attachMovie("forcueball","forcueball",10003);
      forcueball._x = ball1._x;
      forcueball._y = ball1._y;
      forcueball._visible = false;
      cueballplace = false;
   }
}
function motion_end(Void)
{
   trace("motion_end");
   var _loc4_;
   var _loc2_;
   var _loc5_;
   var _loc3_;
   if(!endgame)
   {
      if(!firsttime)
      {
         HOMELINE = TABLE_BORDER_RIGHT;
         line._visible = false;
      }
      if(firsttime && !len_pocket0 && !len_pocket1 && nGameType != 0)
      {
         CLogger.trace("POOL :: changeplayer NO POCKETED firsttime");
         changeplayer();
      }
      _root.anglespin = 0;
      _root.mdx = 1;
      _root.mdy = 0;
      if(!firstcollision && !firsttime && ballchoosed && nGameType != 0)
      {
         pl_scratch(3);
      }
      trace("//////////////////////////" + oPlayer.getName());
      _loc4_ = 1;
      while(_loc4_ <= NUMBERBALLS)
      {
         _b[_loc4_].dx = 0;
         _b[_loc4_].dy = 0;
         _b[_loc4_].SaveX = Math.floor(_b[_loc4_].SaveX);
         _b[_loc4_].SaveY = Math.floor(_b[_loc4_].SaveY);
         _b[_loc4_]._x = _b[_loc4_].SaveX;
         _b[_loc4_]._y = _b[_loc4_].SaveY;
         _loc4_ = _loc4_ + 1;
      }
      if(ballchoosed)
      {
         ballchooseFLAG = true;
      }
      trace("//////////////////////////");
      ENGLISH.Helper.Point_Eng._x = 0;
      ENGLISH.Helper.Point_Eng._y = 0;
      ALLOWNEWHITFlag = false;
      _root.LEN = 0;
      _root.x_place_ball = 0;
      _root.y_place_ball = 0;
      _root.EngX = 0;
      _root.EngY = 0;
      cuefinished = false;
      ball1popal = false;
      blackpopal = false;
      pocket_choose = null;
      napravlenievubrano = false;
      strengthvubrano = false;
      HITDONE = false;
      firstcollision = false;
      object = ball1;
      ball_hitted = null;
      NumberPock = 0;
      power.strength._xscale = 0;
      _loc4_ = 1;
      while(_loc4_ <= 6)
      {
         removeMovieClip(p[_loc4_].pocketch);
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 1;
      while(_loc4_ <= NUMBERBALLS)
      {
         _loc2_ = 1;
         while(_loc2_ <= NUMBERBALLS)
         {
            collision[_loc4_][_loc2_] = false;
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      if(sGameMode.toLowerCase() == "multi")
      {
         comboShot(tempPocket0,tempPocket1,_SCRATCH);
         _loc5_ = "<er bid=\"" + cGamePlugin.getTableId() + "\" u=\"" + cGamePlugin.getMyUserId() + "\" s=\"" + _SCRATCH + "\"  so=\"" + tempPocket0 + "\" st=\"" + tempPocket1 + "\" p=\"" + Number(rightpocket) + "\" >";
         _loc3_ = 1;
         while(_loc3_ <= NUMBERBALLS)
         {
            _loc5_ += "<b  x=\"" + _b[_loc3_].SaveX + "\" y=\"" + _b[_loc3_].SaveY + "\" i=\"" + _loc3_ + "\" s=\"" + Number(_b[_loc3_].isPocketed) + "\"/>";
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ += "</er>";
         cGamePlugin.sendToServer(_loc5_);
      }
      if(scratchflag)
      {
         if(player0_mc.win || player0_mc.active && player0_mc.call_hit)
         {
            CLogger.trace("GAME OVER _SCRATCH " + _SCRATCH);
            if(_b[9].isPocketed && _SCRATCH == 1)
            {
               _nPlayerScore += 500;
            }
            GameOver(player1_mc,"SCRATCH+CALL_HIT");
            return undefined;
         }
         if(player1_mc.win || player1_mc.active && player1_mc.call_hit)
         {
            CLogger.trace("GAME OVER _SCRATCH " + _SCRATCH);
            if(_b[9].isPocketed && _SCRATCH == 1)
            {
               _nOppScore += 500;
            }
            _nPlayerScore += 1000;
            GameOver(player0_mc,"SCRATCH+CALL_HIT");
            return undefined;
         }
         if(!firsttime && !messageBotIsShowing)
         {
            MessageShow(SCRATCH_MESSAGE);
         }
         CLogger.trace("POOL :: changeplayer SCRATCH");
         changeplayer();
         white_ball(START_X,START_Y);
      }
      if(!scratchflag)
      {
         if(player0_mc.win)
         {
            _nPlayerScore += 1500;
            GameOver(player0_mc,"WIN");
            return undefined;
         }
         if(player1_mc.win)
         {
            _nOppScore += 1500;
            GameOver(player1_mc,"WIN");
            return undefined;
         }
         CLogger.trace("POOL :: player0_mc.active " + player0_mc.active + " player0_mc.oldscore " + player0_mc.oldscore + " player0_mc.score " + player0_mc.score + "  " + firsttime);
         CLogger.trace("POOL :: player1_mc.active " + player1_mc.active + " player1_mc.oldscore " + player1_mc.oldscore + " player1_mc.score " + player1_mc.score + "  " + firsttime);
         if(player0_mc.active && player0_mc.oldscore == player0_mc.score && !firsttime)
         {
            CLogger.trace("POOL :: changeplayer NO POCKETED YOU");
            changeplayer();
         }
         else if(player1_mc.active && player1_mc.oldscore == player1_mc.score && !firsttime)
         {
            CLogger.trace("POOL :: changeplayer NO POCKETED COMP");
            changeplayer();
         }
         player0_mc.oldscore = player0_mc.score;
         player1_mc.oldscore = player1_mc.score;
      }
      if(len_pocket0 == 7 && len_pocket1 == 7 && nGameType == 0 && _b[9].isPocketed)
      {
         GameOver(player0_mc,"PRACTICEMODE");
         return undefined;
      }
      if(sGameMode.toLowerCase() == "single")
      {
         trace(sGameMode.toLowerCase());
         if(nGameType == 0)
         {
            if(!_b[1].isPocketed)
            {
               white_ball(_b[1].SaveX,_b[1].SaveY);
            }
            else
            {
               trace("_b[1].isPocketed" + _b[1].isPocketed);
               white_ball(START_X,START_Y);
            }
         }
         ALLOWNEWHIT();
      }
      if(sGameMode.toLowerCase() == "multi")
      {
         oPlayer.mcAvatar.gotoAndStop(1);
         oPartner.mcAvatar.gotoAndStop(1);
         oPlayer.active = false;
         oPartner.active = false;
      }
      if(firsttime)
      {
         firsttime = false;
      }
   }
   MOTIONEND = true;
}
function ALLOWNEWHIT(Void)
{
   pocket_choose = null;
   ALLOWNEWHITFlag = true;
   trace("ALLOWNEWHIT");
   scratchflag = false;
   SCRATCH_MESSAGE = "";
   ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   if(sGameMode.toLowerCase() == "single")
   {
      attachMovie("vector","vector",12611);
      attachMovie("english","englishvector",10012);
      _root.vector.cue.InCue.gotoAndStop(nNumFrameCue);
      vector._x = ball1._x;
      vector._y = ball1._y;
      sx0 = vector.cue._x;
      sy0 = vector.cue._y;
      vector._rotation += 180;
      englishvector._x = vector._x;
      englishvector._y = vector._y;
      _root.dx = -1;
      _root.dy = 0;
      forcueball._visible = true;
      englishvector._xscale = 0;
      englishvector._rotation = vector._rotation;
      if(player0_mc.active)
      {
         player0_mc.mcAvatar.mcTimer.startTimer(_root.nTimePerShot / 1000);
      }
      else if(player1_mc.active)
      {
         player1_mc.mcAvatar.mcTimer.startTimer(_root.nTimePerShot / 1000);
      }
      timerStopped = false;
      if(nGameType == 0)
      {
         player0_mc.active = false;
         player1_mc.active = false;
      }
   }
   _root.dx = -1;
   _root.dy = 0;
   if(!cueballplace)
   {
      _b[1].onPress = PressCueBall;
      _b[1].onRelease = ReleaseCueBall;
      _b[1].onReleaseOutside = ReleaseCueBall;
      _b[1].useHandCursor = false;
   }
   if(cueballplace)
   {
      vector.cue.onPress = PressCue;
      vector.cue.onRelease = ReleaseCue;
      vector.cue.onReleaseOutside = ReleaseCue;
      vector.cue.useHandCursor = false;
   }
   if(len_pocket0 >= 7)
   {
      if(player0_mc.ball == 0 && player0_mc.active)
      {
         player0_mc.call_hit = true;
         ChoosePocket();
         if(player0_mc.bot)
         {
            bot_call_hit = true;
         }
      }
      if(player1_mc.ball == 0 && player1_mc.active)
      {
         player1_mc.call_hit = true;
         ChoosePocket();
         if(player1_mc.bot)
         {
            bot_call_hit = true;
         }
      }
   }
   if(len_pocket1 >= 7)
   {
      if(player0_mc.ball == 1 && player0_mc.active)
      {
         player0_mc.call_hit = true;
         ChoosePocket();
         if(player0_mc.bot)
         {
            bot_call_hit = true;
         }
      }
      if(player1_mc.ball == 1 && player1_mc.active)
      {
         player1_mc.call_hit = true;
         ChoosePocket();
         if(player1_mc.bot)
         {
            trace("-----------------------------------------------------------------------------bot_call_hit");
            bot_call_hit = true;
         }
      }
   }
   if(bot && !endgame)
   {
      trace("BOT");
      botshoot();
   }
   if(nTimePerShot > 0)
   {
      mcTimer.setTimer(nTimePerShot);
      mcTimer.startTimer();
   }
}
function ChoosePocket(Void)
{
   this.attachMovie("choose_pocket","choose_pocket",15790);
   choose_pocket._x = 371.7;
   choose_pocket._y = 267.4;
   vector._visible = false;
   englishvector._visible = false;
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
}
function changeplayer(Void)
{
   if(sGameMode.toLowerCase() == "single")
   {
      CLogger.trace("C H A N G E P L A Y E R " + player0_mc.active + "    " + player1_mc.active);
      player0_mc.oldscore = player0_mc.score;
      player1_mc.oldscore = player1_mc.score;
      if(player0_mc.active)
      {
         player0_mc.active = false;
         player1_mc.active = true;
         radHead1.inHead.gotoAndStop(1);
         radHead2.inHead.gotoAndStop(2);
         if(player1_mc.bot)
         {
            bot = true;
         }
         else
         {
            bot = false;
         }
         trace(" player0_mc.active ");
         player0_mc.mcAvatar.gotoAndStop(1);
         player1_mc.mcAvatar.gotoAndStop(2);
      }
      else
      {
         player0_mc.active = true;
         player1_mc.active = false;
         radHead1.inHead.gotoAndStop(2);
         radHead2.inHead.gotoAndStop(1);
         if(player0_mc.bot)
         {
            bot = true;
         }
         else
         {
            bot = false;
         }
         player0_mc.mcAvatar.gotoAndStop(2);
         player1_mc.mcAvatar.gotoAndStop(1);
      }
   }
}
function collision_order(obj1, obj2)
{
   if(obj1.strength > obj2.strength)
   {
      return 1;
   }
   if(obj2.strength > obj1.strength)
   {
      return 2;
   }
   if(obj2.strength == obj1.strength)
   {
      return 0;
   }
}
function intersection1(obj)
{
   var _loc1_ = 2;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc6_;
   while(_loc1_ <= NUMBERBALLS)
   {
      if(!(!_b[_loc1_].isPocketed || _b[_loc1_] == obj))
      {
         _loc4_ = obj._x - _b[_loc1_]._x;
         _loc3_ = obj._y - _b[_loc1_]._y;
         _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         _loc6_ = _loc5_ - 2 * BALLRADIUS;
         if(_loc6_ <= 0)
         {
            obj._x = _b[_loc1_]._x + 2 * BALLRADIUS + 2;
            intersection1(obj);
         }
      }
      _loc1_ = _loc1_ + 1;
   }
}
function intersection(obj)
{
   var _loc1_ = 2;
   var _loc3_;
   var _loc2_;
   var _loc4_;
   var _loc5_;
   while(_loc1_ <= NUMBERBALLS)
   {
      if(!_b[_loc1_].isPocketed)
      {
         _loc3_ = obj._x - _b[_loc1_]._x;
         _loc2_ = obj._y - _b[_loc1_]._y;
         _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         _loc5_ = _loc4_ - 2 * BALLRADIUS;
         if(_loc5_ <= 0)
         {
            return true;
         }
      }
      _loc1_ = _loc1_ + 1;
   }
   return false;
}
function MessageShow(TXTmessage)
{
   trace("MessageShow ");
   this.attachMovie("message","mes",UtilsClasses.CDepthManager.nMessageDepth);
   mes._x = 400;
   mes._y = 300;
   mes.msg = TXTmessage;
   sndScratch.start();
   mes.onPress = MessageKeyDown;
   mes.useHandCursor = false;
   mes.idTimeout = setTimeout(mes,"onPress",3000);
}
function MessageTurnShow(TXTmessage)
{
   trace("MessageTurnShow ");
   this.attachMovie("messageTurn","mes",UtilsClasses.CDepthManager.nMessageDepth);
   mes._x = 400;
   mes._y = 300;
   mes.msg = TXTmessage;
   mes.onPress = MessageKeyDown;
   mes.useHandCursor = false;
   mes.idTimeout = setTimeout(mes,"onPress",3000);
}
function MessageKeyDown(Void)
{
   clearTimeout(this.idTimeout);
   this.removeMovieClip();
}
function GameOver(obj, reason)
{
   if(sGameMode.toLowerCase() == "single")
   {
      start_game = false;
      endgame = true;
      HITDONE = false;
      removeMovieClip(arrowD);
      removeMovieClip(ring);
      removeMovieClip(vector);
      removeMovieClip(englishvector);
      removeMovieClip(table.ChooseBall1);
      removeMovieClip(table.ChooseBall0);
      removeMovieClip(mes);
      _b[1].onPress = null;
      _b[1].onRelease = null;
      _b[1].onReleaseOutside = null;
      gotoAndStop("gameEndFrame");
      GameOverMes = attachMovie("GameOverScreen","GameOverScreen",UtilsClasses.CDepthManager.nGameOverScreenDepth);
   }
}
function GameOverMessage(Void)
{
   MessageShow(SCRATCH_MESSAGE);
   removeMovieClip(vector);
   removeMovieClip(englishvector);
   removeMovieClip(table.ChooseBall1);
   removeMovieClip(table.ChooseBall0);
}
function RemoveAllFlag()
{
   endgame = true;
   power.strength._xscale = 0;
   var _loc3_ = 1;
   var _loc2_;
   while(_loc3_ <= NUMBERBALLS)
   {
      _loc2_ = 1;
      while(_loc2_ <= NUMBERBALLS)
      {
         collision[_loc3_][_loc2_] = false;
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
   bot = false;
   CueIsDown = false;
   CueBallIsDown = false;
   ALLOWNEWHITFlag = false;
   cuefinished = false;
   ball1popal = false;
   blackpopal = false;
   pocket_choose = null;
   napravlenievubrano = false;
   strengthvubrano = false;
   HITDONE = false;
   firstcollision = false;
   HOMELINE = 190;
   bot_call_hit = false;
   ENGLISH.Helper.Point_Eng._x = 0;
   ENGLISH.Helper.Point_Eng._y = 0;
   _b[1].onPress = null;
   _b[1].onRelease = null;
   _b[1].onReleaseOutside = null;
   removeMovieClip(arrowD);
   removeMovieClip(ring);
   removeMovieClip(vector);
   removeMovieClip(englishvector);
   removeMovieClip(mes);
   removeMovieClip(choose_pocket);
   removeMovieClip(table.ChooseBall0);
   removeMovieClip(table.ChooseBall1);
   _root.x_place_ball = 0;
   _root.y_place_ball = 0;
   taChat.text = "";
   txtMessage.text = "";
   cuefinished = false;
   ball1popal = false;
   scratchflag = false;
   blackpopal = false;
   pocket_choose = null;
   napravlenievubrano = false;
   strengthvubrano = false;
   firstcollision = false;
   object = ball1;
   player0_mc.score = 0;
   player0_mc.oldscore = 0;
   player0_mc.ball = -1;
   player0_mc.active = false;
   player1_mc.score = 0;
   player1_mc.oldscore = 0;
   player1_mc.ball = -1;
   player1_mc.active = false;
   player1_mc.mcAvatar.gotoAndStop(1);
   player0_mc.mcAvatar.gotoAndStop(1);
   firsttime = true;
   ball_hitted = null;
   player0_mc.call_hit = false;
   player1_mc.call_hit = false;
   _root.anglespin = 0;
   _root.mdx = 1;
   _root.mdy = 0;
   top.sc1.text = 0;
   top.sc2.text = 0;
   _loc3_ = 1;
   while(_loc3_ <= 6)
   {
      removeMovieClip(p[_loc3_].pocketch);
      _loc3_ = _loc3_ + 1;
   }
   _loc3_ = 1;
   while(_loc3_ <= 16)
   {
      _b[_loc3_].removeMovieClip();
      _s[_loc3_].removeMovieClip();
      _loc3_ = _loc3_ + 1;
   }
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   bottomTable.removeMovieClip();
   onBottomTable.removeMovieClip();
   ENGLISH.removeMovieClip();
   tableTop.removeMovieClip();
   player0_mc.removeMovieClip();
   player1_mc.removeMovieClip();
   title.removeMovieClip();
   SoundBtn.removeMovieClip();
   HelpBtn.removeMovieClip();
   forcueball.removeMovieClip();
}
function pl_scratch(num)
{
   var _loc1_;
   var _loc3_;
   var _loc2_;
   if(player0_mc.active)
   {
      _loc3_ = player0_mc.name;
      _loc2_ = player1_mc.name;
   }
   else
   {
      _loc2_ = player0_mc.name;
      _loc3_ = player1_mc.name;
   }
   switch(num)
   {
      case 1:
         _loc1_ = "Cue ball pocketed. ";
         break;
      case 2:
         _loc1_ = "Opponent\'s ball pocketed. ";
         break;
      case 3:
         _loc1_ = "You didn\'t hit a thing. ";
         break;
      case 4:
         _loc1_ = "Opponent\'s ball first hit. ";
         break;
      case 5:
         _loc1_ = "Time\'s up. ";
   }
   var _loc4_ = _loc2_.length <= 10 ? _loc2_ : _loc2_.substr(0,10) + "...";
   SCRATCH_MESSAGE = _loc1_ + "\n" + _loc4_ + " has a free shot.";
   _SCRATCH = num;
   scratchflag = true;
}
function fall_in_pocket(obj, pocket)
{
   this.pocket = pocket;
   obj.isPocketedStill = 30;
   obj.pocket = this.pocket;
   obj.isPocketed = true;
   if(obj.vid == 0)
   {
      len_pocket0++;
      tempPocket0++;
   }
   if(obj.vid == 1)
   {
      len_pocket1++;
      tempPocket1++;
   }
   var _loc3_ = len_pocket0 + len_pocket1;
   if(_b[9].isPocketed)
   {
      _loc3_ = _loc3_ + 1;
   }
   if(ballchoosed)
   {
      if(player0_mc.ball == 0)
      {
         player0_mc.tfBalls.text = 7 - len_pocket0;
         player1_mc.tfBalls.text = 7 - len_pocket1;
         if(sGameMode == "single")
         {
            _nPlayerScore = len_pocket0 * 500;
            _nOppScore = len_pocket1 * 500;
         }
      }
      else
      {
         player0_mc.tfBalls.text = 7 - len_pocket1;
         player1_mc.tfBalls.text = 7 - len_pocket0;
         if(sGameMode == "single")
         {
            _nPlayerScore = len_pocket1 * 500;
            _nOppScore = len_pocket0 * 500;
         }
      }
   }
   return _loc3_;
}
function setHitDirection(Ddx, Ddy, Dstrength)
{
   var Dcol = new Array();
   var Dcolk = new Array();
   var Dfirstcol = new Object();
   var bll = new Object();
   var Dobj = new Object();
   var p = 0;
   var Dd = -1;
   var Dxp = ball1._x;
   var Dyp = ball1._y;
   var Dxp0;
   var Dyp0;
   var DTborder = -1;
   var DEngX = _root.EngX;
   var DEngY = _root.EngY;
   englishvector._xscale = Dstrength;
   _root.attachMovie("ring","ring",9001);
   _root.ring._x = Dxp;
   _root.ring._y = Dyp;
   removeMovieClip(_root.arrowD);
   var dfind = false;
   while(!dfind && Dstrength && DTborder == -1)
   {
      var s = 2;
      while(s <= NUMBERBALLS)
      {
         Dball = eval("ball" + s);
         Dd = mycollision(ball1,Dball,Dxp,Dyp,Dball._x,Dball._y);
         if(Dd >= 0)
         {
            Dcol[s] = balls_length;
            Dcolk[s] = Dd;
            dfind = true;
         }
         s++;
      }
      if(!dfind && DTborder == -1)
      {
         Dxp0 = Dxp;
         Dyp0 = Dyp;
         Dxp += Ddx * Dstrength;
         Dyp += Ddy * Dstrength;
         Dobj.dx = Ddx;
         Dobj.dy = Ddy;
         Dobj.xtemp = Dxp;
         Dobj.ytemp = Dyp;
         Dobj._x = ball1._x;
         Dobj._y = ball1._y;
         Dobj.strength = Dstrength;
         DTborder = table_border(Dobj,Dxp,Dyp,Dxp0,Dyp0);
         if(DTborder == 0)
         {
            _root.attachMovie("arrow","arrowD",9000);
            _root.arrowD._x = Dobj.xtemp;
            _root.arrowD._y = Dobj.ytemp;
            var DEnglx = Dobj.dx + DEngX;
            var DEngly = Dobj.dy + DEngY;
            var newLen = Math.sqrt(DEnglx * DEnglx + DEngly * DEngly);
            DEnglx /= newLen;
            DEngly /= newLen;
            _root.arrowD._rotation = Math.atan(DEngly / DEnglx) * 180 / 3.141592653589793;
            if(DEnglx < 0)
            {
               _root.arrowD._rotation += 180;
            }
            _root.arrowD._xscale = 30;
            _root.ring._x = Dobj.xtemp;
            _root.ring._y = Dobj.ytemp;
            var BallToBorderX = Dobj.xtemp - ball1._x;
            var BallToBorderY = Dobj.ytemp - ball1._y;
            var BallToBorder = Math.sqrt(BallToBorderX * BallToBorderX + BallToBorderY * BallToBorderY);
            englishvector._xscale = BallToBorder;
            return undefined;
         }
         Dstrength *= FORCE_FR;
         if(Dstrength <= CONST_INF_VEL)
         {
            Dstrength = 0;
         }
         DEngX *= 0.8;
         DEngY *= 0.8;
         if(Math.abs(DEngX) <= 0.02)
         {
            _root.DEngX = 0;
         }
         if(Math.abs(DEngY) <= 0.02)
         {
            _root.DEngY = 0;
         }
         englishvector._xscale += Dstrength;
      }
   }
   if(dfind)
   {
      do
      {
         p++;
         Dfirstcol.num = Dcol[p];
         Dfirstcol.numk = Dcolk[p];
         Dfirstcol.ball = p;
      }
      while(!Dcol[p]);
      var g = 2;
      while(g <= NUMBERBALLS)
      {
         if(Dcolk[g] < Dfirstcol.numk)
         {
            Dfirstcol.num = Dcol[g];
            Dfirstcol.numk = Dcolk[g];
            Dfirstcol.ball = g;
         }
         g++;
      }
   }
   if(Dfirstcol.numk >= 0)
   {
      Dxp += Ddx * Dfirstcol.numk;
      Dyp += Ddy * Dfirstcol.numk;
      englishvector._xscale -= Dstrength;
      englishvector._xscale += Dfirstcol.numk;
      ring._x = Dxp;
      ring._y = Dyp;
      var Dball_hitted = eval("ball" + Dfirstcol.ball);
      var Dline_action_q_x = (Dball_hitted._x - Dxp) / 20;
      var Dline_action_q_y = (Dball_hitted._y - Dyp) / 20;
      var Dline_action_s_x = - Dline_action_q_x;
      var Dline_action_s_y = - Dline_action_q_y;
      var Dac_q = Ddx * Dline_action_q_x + Ddy * Dline_action_q_y;
      var Dac_s = 0;
      var Dxline_proection_q_x = Dac_q * Dline_action_q_x;
      var Dxline_proection_q_y = Dac_q * Dline_action_q_y;
      var Dnormal_line_q_x = Ddx - Dxline_proection_q_x;
      var Dnormal_line_q_y = Ddy - Dxline_proection_q_y;
      var Dxline_proection_s_x = 0;
      var Dxline_proection_s_y = 0;
      var Dnormal_line_s_x = 0;
      var Dnormal_line_s_y = 0;
      var Ds_dx = Dnormal_line_s_x + Dxline_proection_q_x;
      var Ds_dy = Dnormal_line_s_y + Dxline_proection_q_y;
      var Dlen_s = Math.sqrt(Ds_dx * Ds_dx + Ds_dy * Ds_dy);
      if(Dlen_s == 0)
      {
         Dlen_s = 1;
      }
      var Dfinddx = Ds_dx / Dlen_s;
      var Dfinddy = Ds_dy / Dlen_s;
      _root.attachMovie("arrow","arrowD",9000);
      _root.arrowD._x = Dball_hitted._x;
      _root.arrowD._y = Dball_hitted._y;
      if(!Dball_hitted && (DTborder == -1 || DTborder == 1))
      {
         _root.arrowD._x = -2000;
         _root.arrowD._y = -2000;
      }
      _root.arrowD._rotation = Math.atan(Dfinddy / Dfinddx) * 180 / 3.141592653589793;
      if(Dfinddx < 0)
      {
         _root.arrowD._rotation += 180;
      }
      _root.arrowD._xscale = 30;
      var g = 1;
      while(g <= NUMBERBALLS)
      {
         Dcol[g] = null;
         Dcolk[g] = null;
         Dfirstcol.num = null;
         Dfirstcol.numk = null;
         Dfirstcol.ball = null;
         p = 0;
         g++;
      }
   }
}
function SolveRotation(VecRot)
{
   var _loc5_ = Math.sqrt(_root.x_place_ball * _root.x_place_ball + _root.y_place_ball * _root.y_place_ball);
   if(_loc5_)
   {
      eng_x = _root.x_place_ball;
      eng_y = _root.y_place_ball;
   }
   else
   {
      eng_x = 0;
      eng_y = 0;
      _loc5_ = 1;
   }
   var _loc4_ = (VecRot - 90) / _root.CONST_TO_GRAD;
   var _loc3_ = Math.cos(_loc4_);
   var _loc2_ = Math.sin(_loc4_);
   eng_x_rotate = eng_x * _loc3_ - eng_y * _loc2_;
   eng_y_rotate = eng_x * _loc2_ + eng_y * _loc3_;
   EngX = eng_x_rotate / 5;
   EngY = eng_y_rotate / 5;
}
function comboShot(tp0, tp1, nScr)
{
   return undefined;
}
function serverSaidStartGame(_timePerShot)
{
   nTimePerShot = _timePerShot;
   MyApp._oGameManager.initPlayers(_sUserName,_sOpName);
   MyApp._oGameManager.startGame(_timePerShot);
}
function gamePause(__flag)
{
   if(sGameMode == "multi")
   {
      return undefined;
   }
   if(__flag)
   {
      MyApp._oGameManager._bHelp = true;
      if(player0_mc.active)
      {
         pausedTime = player0_mc.mcAvatar.mcTimer.gettimer();
         player0_mc.mcAvatar.mcTimer.stopTimer();
      }
      else if(player1_mc.active)
      {
         pausedTime = player1_mc.mcAvatar.mcTimer.gettimer();
         player1_mc.mcAvatar.mcTimer.stopTimer();
      }
   }
   else
   {
      MyApp._oGameManager._bHelp = false;
      if(player0_mc.active && !timerStopped)
      {
         player0_mc.mcAvatar.mcTimer.startTimer(pausedTime);
      }
      else if(player1_mc.active && !timerStopped)
      {
         player1_mc.mcAvatar.mcTimer.startTimer(pausedTime);
      }
   }
}
function setPlayersScore(_playerScore, _oppScore)
{
   if(_playerScore != null)
   {
      _nPlayerScore = Number(_playerScore);
   }
   if(_oppScore != null)
   {
      _nOppScore = Number(_oppScore);
   }
}
function setChosenPocket(_chosenPocket)
{
   f_pock = this["pocket" + _chosenPocket];
   f_pock.attachMovie("pocketch","pocketch",3);
   f_pock.pocketch.gotoAndStop(_chosenPocket);
   pocket_choose = f_pock;
}
var FORCE_FR = 0.97;
var CONST_SPIN = 0.5;
var CONST_INF_VEL = 0.1;
var CONST_SUP_VEL = 30;
var CONST_TO_GRAD = 57.29577951308232;
var BALLRADIUS = 10;
var BALLDIAMETR2 = 4 * BALLRADIUS * BALLRADIUS;
var BALLDIAMETR = 2 * BALLRADIUS;
var TABLE_X = 135;
var TABLE_Y = 127;
var TABLE_WIDTH = 475;
var TABLE_HEIGHT = 267;
var START_X = 230;
var START_Y = 255;
var NUMBERBALLS = 16;
var START_RACK_X = 570;
var START_RACK_Y = 190;
var TABLE_BORDER_UP = TABLE_Y + BALLRADIUS;
var TABLE_BORDER_DOWN = TABLE_Y + TABLE_HEIGHT - BALLRADIUS;
var TABLE_BORDER_LEFT = TABLE_X + BALLRADIUS;
var TABLE_BORDER_RIGHT = TABLE_X + TABLE_WIDTH - BALLRADIUS;
var HOMELINE = 240;
var POCKET_START_X = 600;
var POCKET_START_Y = 455;
var POCKET_RADIUS = 12;
var CENTER_TABLE_X = TABLE_X + TABLE_WIDTH / 2;
var CENTER_TABLE_Y = TABLE_Y + TABLE_HEIGHT / 2;
var POCKET_DIAMETR2 = 2 * POCKET_RADIUS * POCKET_RADIUS;
var SQRT3 = 2;
var FRAME_MAX = 50;
var ROUND = 10000;
var FIX = false;
var rightpocket = false;
var TRot = 0;
var ballToBallClearNum = 0;
var globalSound = new Sound(this);
sndBallIn = new Sound(soundHolder);
sndOppBallIn = new Sound(soundHolder);
sndBreak = new Sound(soundHolder);
sndRollOver = new Sound(soundHolder);
sndScratch = new Sound(soundHolder);
sndBallToBall = new Sound(soundHolder);
sndBallIn.attachSound("Ball_In");
sndOppBallIn.attachSound("Ball_In_Opponents_Ball");
sndBreak.attachSound("Break");
sndRollOver.attachSound("Button_Rollover");
sndScratch.attachSound("Scratch");
sndBallToBall.attachSound("BALL2BALLHIT");
var messageBotIsShowing = false;
var _nPlayerScore = 0;
var _nOppScore = 0;
var aPositions = [6,13,5,12,4,14,16,8,11,7,9,3,15,10,2];
var collision = new Array();
var i = 1;
while(i <= NUMBERBALLS)
{
   collision[i] = [];
   var j = 1;
   while(j <= NUMBERBALLS)
   {
      collision[i][j] = false;
      j++;
   }
   i++;
}
var p = new Array();
var _b = new Array(new Object({SaveX:Number,SaveY:Number}));
var _s = new Array();
var Hit = new Object();
var KOEF_STRENGTH;
var NumberPock = 0;
var FRAMECALC = 0;
var StepCount = 0;
var ball_hitted_first;
var PrevCalculateFinish = false;
var MOTIONEND = false;
var FRAMECALCEND = 0;
var cueballplace = true;
var sDX;
var sDY;
var sPower;
var sXpos;
var sYpos;
var tempPocket0;
var tempPocket1;
player0_mc.score = 0;
player0_mc.oldscore = 0;
player0_mc.ball = -1;
player0_mc.active = false;
player1_mc.score = 0;
player1_mc.oldscore = 0;
player1_mc.ball = -1;
player1_mc.active = false;
onMouseMove = function()
{
   var _loc2_;
   var _loc3_;
   var _loc4_;
   var _loc10_;
   var _loc5_;
   var _loc9_;
   var _loc8_;
   var _loc6_;
   var _loc7_;
   if(start_game && ALLOWNEWHITFlag && !HITDONE)
   {
      if(!bot && !choose_pocket)
      {
         if(!cueballplace && CueBallIsDown)
         {
            if(_xmouse > TABLE_BORDER_LEFT && _xmouse < HOMELINE && _ymouse > TABLE_BORDER_UP && _ymouse < TABLE_BORDER_DOWN)
            {
               _b[1].SaveX = Math.floor(_root._xmouse);
               _b[1].SaveY = Math.floor(_root._ymouse);
               _b[1]._x = _b[1].SaveX;
               _b[1]._y = _b[1].SaveY;
               _loc2_ = ball1._x - CENTER_TABLE_X;
               _loc3_ = ball1._y - CENTER_TABLE_Y;
               _loc4_ = Math.abs(_loc2_) / _loc2_;
               _loc10_ = Math.abs(_loc3_) / _loc3_;
               _s[1]._xscale = _loc4_ * 100 + _loc2_ / 5;
               _s[1]._x = ball1._x + _loc2_ / 7 + _loc2_ / 20;
               _s[1]._y = ball1._y + _loc3_ / 4;
               _s[1]._rotation = _loc4_ * _loc3_ / 3;
               forcueball._x = ball1._x;
               forcueball._y = ball1._y;
               vector._x = ball1._x;
               vector._y = ball1._y;
               englishvector._x = vector._x;
               englishvector._y = vector._y;
               englishvector._rotation = vector._rotation;
            }
         }
         if(cueballplace && CueIsDown)
         {
            if(!FIX)
            {
               mx1 = ball1._x;
               my1 = - ball1._y;
               mx2 = _root._xmouse;
               my2 = - _root._ymouse;
               _root.mdx = mx2 - mx1;
               _root.mdy = my2 - my1;
               napravlenie = Math.atan(_root.mdy / _root.mdx);
               vector._rotation = (- napravlenie) * CONST_TO_GRAD;
               if(_root.mdx < 0)
               {
                  vector._rotation -= 180;
               }
               _loc5_ = Math.sqrt(_root.mdy * _root.mdy + _root.mdx * _root.mdx);
               dx = _root.mdx / _loc5_;
               dy = (- _root.mdy) / _loc5_;
            }
            englishvector._x = vector._x;
            englishvector._y = vector._y;
            englishvector._rotation = vector._rotation + _root.anglespin;
            mousx1 = vector._xmouse;
            mousy1 = vector._ymouse;
            mousdx = mousx1 - mousx0;
            mousdy = mousy1 - mousy0;
            mousx0 = mousx1;
            mousy0 = mousy1;
            if(mousdx > 0)
            {
               if(power.strength._xscale < 1300)
               {
                  _loc9_ = - _b[1].dx;
                  _loc8_ = - _b[1].dy;
                  vector.cue._x += mousdx;
                  power.strength._xscale += mousdx * 10;
                  if(power.strength._xscale > 1300)
                  {
                     power.strength._xscale = 1300;
                  }
               }
            }
            if(mousdx < 0)
            {
               if(power.strength._xscale > 0)
               {
                  _loc9_ = - b[1].dx;
                  _loc8_ = - b[1].dy;
                  if(vector.cue._x > sx0)
                  {
                     vector.cue._x += mousdx;
                     if(vector.cue._x < sx0)
                     {
                        vector.cue._x = sx0;
                     }
                  }
                  power.strength._xscale += mousdx * 10;
                  if(power.strength._xscale < 0)
                  {
                     power.strength._xscale = 0;
                  }
               }
            }
            _loc6_ = 0.14307692307692307 * power.strength._xscale;
            power_mc.innerPower_mc._y = - _loc6_;
            if(sGameMode.toLowerCase() == "multi" && (getTimer() - TRot > 50 || TRot == 0))
            {
               TRot = getTimer();
               _loc7_ = "<cs bid=\"" + cGamePlugin.getTableId() + "\" cx=\"" + vector.cue._x + "\" a=\"" + vector._rotation + "\" wx=\"" + _b[1].SaveX + "\" wy=\"" + _b[1].SaveY + "\" f=\"" + power.strength._xscale + "\" />";
            }
            _b[1].dx = - dx;
            _b[1].dy = - dy;
            _b[1].dx = Math.floor(_b[1].dx * ROUND) / ROUND;
            _b[1].dy = Math.floor(_b[1].dy * ROUND) / ROUND;
            SolveRotation(_root.vector._rotation);
            if(!firsttime)
            {
               _b[1].strength = Math.floor(power.strength._xscale / 10 / 5);
            }
            else
            {
               _b[1].strength = Math.floor(1.5 * power.strength._xscale / 10 / 5);
            }
            if(nShootGuide == 0)
            {
               setHitDirection(_b[1].dx,_b[1].dy,_b[1].strength);
            }
         }
      }
   }
};
onEnterFrame = function()
{
   if(MyApp._oGameManager._bHelp)
   {
      return undefined;
   }
   var _loc7_ = new Array();
   var _loc11_ = new Array();
   var _loc4_ = new Object();
   var _loc6_ = 0;
   var _loc8_ = -1;
   var _loc2_;
   var _loc13_;
   var _loc12_;
   var _loc10_;
   var _loc14_;
   var _loc19_;
   var _loc21_;
   if(HITDONE && FRAMECALC <= FRAMECALCEND)
   {
      _loc2_ = 1;
      while(_loc2_ <= NUMBERBALLS)
      {
         if(!_b[_loc2_].isPocketed)
         {
            _loc13_ = _b[_loc2_].coord_x[FRAMECALC - 1] - _b[_loc2_].coord_x[FRAMECALC];
            _loc12_ = _b[_loc2_].coord_y[FRAMECALC - 1] - _b[_loc2_].coord_y[FRAMECALC];
            _loc10_ = Math.sqrt(_loc13_ * _loc13_ + _loc12_ * _loc12_);
            if(_loc10_ > 0)
            {
               rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,_b[_loc2_].strip,51);
               rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,_b[_loc2_].number,1);
            }
            if(_b[_loc2_].collide[FRAMECALC])
            {
               if(MyApp._oGameManager._bSound)
               {
                  sndBallToBall.start();
               }
            }
            _b[_loc2_].SaveX = _b[_loc2_].coord_x[FRAMECALC];
            _b[_loc2_].SaveY = _b[_loc2_].coord_y[FRAMECALC];
            _b[_loc2_]._x = _b[_loc2_].SaveX;
            _b[_loc2_]._y = _b[_loc2_].SaveY;
            _loc14_ = _b[_loc2_]._x - CENTER_TABLE_X;
            _loc19_ = _b[_loc2_]._y - CENTER_TABLE_Y;
            _loc21_ = Math.abs(_loc14_) / _loc14_;
            _s[_loc2_]._xscale = _loc21_ * 100 + _loc14_ / 5;
            _s[_loc2_]._x = _b[_loc2_]._x + _loc14_ / 20;
            _s[_loc2_]._y = _b[_loc2_]._y + _loc19_ / 20;
            _s[_loc2_]._rotation = _loc21_ * _loc19_ / 3;
            if(_b[_loc2_].pocketBall[FRAMECALC])
            {
               if(_b[_loc2_].vid != player0_mc.ball && player0_mc.active && !firsttime && ballchooseFLAG)
               {
                  sndOppBallIn.start();
               }
               else
               {
                  sndBallIn.start();
               }
               _b[_loc2_].numPock = fall_in_pocket(_b[_loc2_],_b[_loc2_].__pocket[FRAMECALC]);
               _s[_loc2_]._visible = false;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(motionEnd[FRAMECALC] && !motion)
      {
         motion_end();
      }
      FRAMECALC++;
   }
   var _loc3_;
   var _loc5_;
   var _loc18_;
   var _loc20_;
   var _loc22_;
   var _loc16_;
   if(HITDONE && FRAMECALC > FRAMECALCEND)
   {
      motion = false;
      _loc2_ = 1;
      while(_loc2_ <= NUMBERBALLS)
      {
         if(!_b[_loc2_].isPocketed)
         {
            COLLIDE = false;
            _b[_loc2_].xpos = _b[_loc2_].SaveX;
            _b[_loc2_].ypos = _b[_loc2_].SaveY;
            if(_b[_loc2_].strength)
            {
               _loc3_ = 1;
               while(_loc3_ <= NUMBERBALLS)
               {
                  if(_loc3_ != _loc2_)
                  {
                     if(!_b[_loc3_].isPocketed)
                     {
                        _b[_loc3_].xpos = _b[_loc3_].SaveX;
                        _b[_loc3_].ypos = _b[_loc3_].SaveY;
                        if(!collision[_loc3_][_loc2_])
                        {
                           _loc8_ = mycollision(_b[_loc2_],_b[_loc3_],_b[_loc2_].xpos,_b[_loc2_].ypos,_b[_loc3_].xpos,_b[_loc3_].ypos);
                        }
                        else
                        {
                           _loc8_ = -1;
                        }
                        if(_loc8_ >= 0)
                        {
                           _loc7_[_loc3_] = balls_length;
                           _loc11_[_loc3_] = _loc8_;
                           COLLIDE = true;
                        }
                     }
                  }
                  _loc3_ = _loc3_ + 1;
               }
               if(COLLIDE)
               {
                  do
                  {
                     _loc6_ = _loc6_ + 1;
                     _loc4_.num = _loc7_[_loc6_];
                     _loc4_.numk = _loc11_[_loc6_];
                     _loc4_.ball = _loc6_;
                  }
                  while(!_loc7_[_loc6_]);
                  _loc5_ = 1;
                  while(_loc5_ <= NUMBERBALLS)
                  {
                     if(_loc7_[_loc5_] < _loc4_.num)
                     {
                        _loc4_.num = _loc7_[_loc5_];
                        _loc4_.numk = _loc11_[_loc5_];
                        _loc4_.ball = _loc5_;
                     }
                     _loc5_ = _loc5_ + 1;
                  }
                  if(_loc4_.numk >= 0)
                  {
                     Refraction(_b[_loc2_],_b[_loc4_.ball],_loc4_.numk);
                     _loc18_ = collision_order(_b[_loc2_],_b[_loc4_.ball]);
                     if(_loc18_ == 1)
                     {
                        _b[_loc4_.ball].strength = _b[_loc2_].strength * 0.9;
                        _b[_loc2_].strength *= 0.5;
                        collision[_loc2_][_loc4_.ball] = true;
                     }
                     if(_loc18_ == 2)
                     {
                        _b[_loc4_.ball].strength *= 0.9;
                        _b[_loc2_].strength = _b[_loc4_.ball].strength * 0.5;
                        collision[_loc2_][_loc4_.ball] = true;
                     }
                     if(_loc18_ == 0)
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
               _loc7_ = new Array();
               _loc11_ == new Array();
               _loc4_.num = null;
               _loc4_.numk = null;
               _loc4_.ball = null;
               _loc6_ = 0;
               if(!COLLIDE)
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
                  motion = true;
               }
               _loc20_ = false;
               _loc22_ = false;
               table_border(_b[_loc2_],_b[_loc2_].xtemp,_b[_loc2_].ytemp,_b[_loc2_].xpos,_b[_loc2_].ypos);
               if(_pocket_ != null)
               {
                  _loc16_ = _pocket_;
                  _loc20_ = true;
                  _b[_loc2_].SaveX = _loc16_._x;
                  _b[_loc2_].SaveY = _loc16_._y;
                  _b[_loc2_].strength = 0;
                  _b[_loc2_]._x = _b[_loc2_].SaveX;
                  _b[_loc2_]._y = _b[_loc2_].SaveY;
                  _loc14_ = _b[_loc2_]._x - CENTER_TABLE_X;
                  _loc19_ = _b[_loc2_]._y - CENTER_TABLE_Y;
                  _loc21_ = Math.abs(_loc14_) / _loc14_;
                  _s[_loc2_]._xscale = _loc21_ * 100 + _loc14_ / 5;
                  _s[_loc2_]._x = _b[_loc2_]._x + _loc14_ / 20;
                  _s[_loc2_]._y = _b[_loc2_]._y + _loc19_ / 20;
                  _s[_loc2_]._rotation = _loc21_ * _loc19_ / 3;
                  _loc13_ = _b[_loc2_].xpos - _b[_loc2_]._x;
                  _loc12_ = _b[_loc2_].ypos - _b[_loc2_]._y;
                  _loc10_ = Math.sqrt(_loc13_ * _loc13_ + _loc12_ * _loc12_);
                  if(_loc10_ > 0)
                  {
                     rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 4,_b[_loc2_].strip,51);
                     rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 4,_b[_loc2_].number,1);
                  }
                  if(_b[_loc2_].vid != player0_mc.ball && player0_mc.active && !firsttime && ballchooseFLAG)
                  {
                     sndOppBallIn.start();
                  }
                  else
                  {
                     sndBallIn.start();
                  }
                  _b[_loc2_].numPock = fall_in_pocket(_b[_loc2_],_loc16_);
                  _s[_loc2_]._visible = false;
               }
               if(!_loc20_)
               {
                  _loc13_ = _b[_loc2_].xpos - _b[_loc2_].xtemp;
                  _loc12_ = _b[_loc2_].ypos - _b[_loc2_].ytemp;
                  _loc10_ = Math.sqrt(_loc13_ * _loc13_ + _loc12_ * _loc12_);
                  if(_loc10_ > 0)
                  {
                     rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,_b[_loc2_].strip,51);
                     rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,_b[_loc2_].number,1);
                  }
                  if(COLLIDE)
                  {
                     if(MyApp._oGameManager._bSound)
                     {
                        sndBallToBall.start();
                     }
                  }
                  _b[_loc2_].SaveX = Math.floor(_b[_loc2_].xtemp * ROUND) / ROUND;
                  _b[_loc2_].SaveY = Math.floor(_b[_loc2_].ytemp * ROUND) / ROUND;
                  _b[_loc2_]._x = _b[_loc2_].SaveX;
                  _b[_loc2_]._y = _b[_loc2_].SaveY;
                  _loc14_ = _b[_loc2_]._x - CENTER_TABLE_X;
                  _loc19_ = _b[_loc2_]._y - CENTER_TABLE_Y;
                  _loc21_ = Math.abs(_loc14_) / _loc14_;
                  _s[_loc2_]._xscale = _loc21_ * 100 + _loc14_ / 5;
                  _s[_loc2_]._x = _b[_loc2_]._x + _loc14_ / 20;
                  _s[_loc2_]._y = _b[_loc2_]._y + _loc19_ / 20;
                  _s[_loc2_]._rotation = _loc21_ * _loc19_ / 3;
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   var _loc17_;
   var _loc15_;
   var _loc9_;
   if(HITDONE)
   {
      if(ball_hitted_first)
      {
         if(oPlayer.active && oPlayer.ball != ball_hitted_first.vid && ball_hitted_first.vid != 8 && !oPlayer.call_hit && ballchooseFLAG)
         {
            pl_scratch(4);
         }
         if(oPartner.active && oPartner.ball != ball_hitted_first.vid && ball_hitted_first.vid != 8 && !oPartner.call_hit && ballchooseFLAG)
         {
            pl_scratch(4);
         }
         if(oPartner.active && oPartner.call_hit && ball_hitted_first.vid != 8)
         {
            pl_scratch(4);
         }
         if(oPlayer.active && oPlayer.call_hit && ball_hitted_first.vid != 8)
         {
            pl_scratch(4);
         }
      }
      _loc10_ = 1;
      while(_loc10_ <= NUMBERBALLS)
      {
         ballPock = _b[_loc10_];
         if(ballPock.isPocketedStill > 0)
         {
            ballPock.isPocketedStill--;
            motion = true;
            ballPock._xscale *= 0.99;
            ballPock._yscale *= 0.99;
            ballPock._alpha -= 20;
            if(ballPock.isPocketedStill == 0)
            {
               popadanie(ballPock,ballPock.pocket);
               if(ballPock._x > 570)
               {
                  trace(ballPock._visible);
                  ballPock._visible = false;
               }
               ballPock.isBALLRACK = true;
               ballPock.NumF = ballPock.numPock * (2 * BALLRADIUS + 2) + 170;
               ballPock.NumSteps = Math.floor((ballPock._x - ballPock.NumF) / 3);
            }
         }
         _loc10_ = _loc10_ + 1;
      }
      _loc17_ = 2;
      while(_loc17_ <= NUMBERBALLS)
      {
         ballPock = _b[_loc17_];
         if(ballPock.isBALLRACK && ballPock.NumSteps > 0)
         {
            ballPock.NumSteps--;
            motion = true;
            ballPock.xpos = ballPock.SaveX;
            ballPock.ypos = ballPock.SaveY;
            ballPock.SaveX += ballPock.dx * ballPock.strength;
            ballPock.SaveY += ballPock.dy * ballPock.strength;
            ballPock._x = ballPock.SaveX;
            ballPock._y = ballPock.SaveY;
            if(ballPock._x < 570)
            {
               ballPock._visible = true;
            }
            _loc13_ = ballPock.xpos - ballPock.SaveX;
            _loc12_ = ballPock.ypos - ballPock.SaveY;
            _loc10_ = Math.sqrt(_loc13_ * _loc13_ + _loc12_ * _loc12_);
            if(_loc10_ > 0)
            {
               rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,ballPock.strip,51);
               rotate((- _loc13_) / _loc10_,_loc12_ / _loc10_,_loc10_ / 7,ballPock.number,1);
            }
            if(ballPock.NumSteps <= 0)
            {
               ballPock.isBALLRACK = false;
            }
         }
         _loc17_ = _loc17_ + 1;
      }
      if(!motion && !endgame && FRAMECALC >= FRAMECALCEND + 1)
      {
         trace("FRAMECALC=" + FRAMECALC);
         motion_end();
      }
      _loc15_ = 1;
      while(_loc15_ <= NUMBERBALLS)
      {
         _loc9_ = 1;
         while(_loc9_ <= NUMBERBALLS)
         {
            collision[_loc15_][_loc9_] = false;
            _loc9_ = _loc9_ + 1;
         }
         _loc15_ = _loc15_ + 1;
      }
   }
   StepCount++;
};
if(sGameMode == "single")
{
   player1_mc.bot = true;
   serverSaidStartGame(60000);
}
