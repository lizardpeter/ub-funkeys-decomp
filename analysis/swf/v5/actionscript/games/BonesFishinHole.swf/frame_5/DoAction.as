function CGame(a_root)
{
   var _loc1_ = this;
   _loc1_.ROOT = a_root;
   _loc1_.PRICES_DEPTH = 1500;
   _loc1_.UI_DEPTH = 1000;
   _loc1_.MESSAGE_DEPTH = 999;
   _loc1_.MESSAGEPOPUP_DEPTH = 1001;
   _loc1_.KEYBOARD_DEPTH = 998;
   _loc1_.FISH_DEPTH = 100;
   _loc1_.FISH_MOVE_CONTROL_DEPTH = 997;
   _loc1_.CREEL_DEPTH = 996;
   _loc1_.FIELD_WIDTH = 800;
   _loc1_.FIELD_HEIGHT = 600;
   _loc1_.FISH_LEFT_BOUND = -75;
   _loc1_.FISH_RIGHT_BOUND = 880;
   _loc1_.FISH_TOP_BOUND = 230;
   _loc1_.FISH_BOTTOM_BOUND = 520;
   _loc1_.LEVEL_UNDER_WATER = 130;
   _loc1_.FISH_SPEED_X = 50;
   _loc1_.FISH_SPEED_Y = 1;
   _loc1_.CREEL_RADIUS = 100;
   _loc1_.ROUNDS = 11;
   _loc1_.bln_creelProceed = false;
   _loc1_.bln_pause_game = true;
   _loc1_.num_curr_round = 0;
   _loc1_.reelupFish = new Array();
   _loc1_.currentRU = 3;
   _root.Game.blnJunkOn = false;
}
function CPlayer()
{
   this.score = 0;
}
function CBoat()
{
   var _loc1_ = this;
   _loc1_.SPEED_WITH_ENGINE = 7;
   _loc1_.SPEED_WITH_OAR = 7;
   _loc1_.LEFT_BOUND = 40;
   _loc1_.RIGHT_BOUND = 660;
   _loc1_.HOOK_ORIGIN_POSITION = 120;
   _loc1_.HOOK_BOTTOM_POSITION = 550;
   _loc1_.line_delta_x;
   _loc1_.line_delta_y;
   _loc1_.bln_motor_run = false;
   _loc1_.bln_oar_run = false;
   _loc1_.gasoline_capacity = _loc1_.SPEED_WITH_ENGINE * 6 * 9;
   _loc1_.gasoline = _loc1_.gasoline_capacity;
   _loc1_.hook_speed = 5;
   _loc1_.line_level = 1;
}
function openCantBuyWindow()
{
   this.attachMovie("id_wndCantBuy","wndCantBuy",Game.MESSAGEPOPUP_DEPTH);
   centerWindow(wndCantBuy);
}
function openNothingBuyWindow()
{
   this.attachMovie("id_wndNothingBuy","wndNothingBuy",Game.MESSAGEPOPUP_DEPTH);
   centerWindow(wndNothingBuy);
}
function onBtnWndAreYouShureYes_click()
{
   fscommand("quit");
}
function onBtnOk_click(sender)
{
   sender.removeMovieClip();
}
function onBtnMenuPlay_click()
{
   gotoAndStop("play");
   play();
}
function onBtnMenuHelp_click()
{
   this.attachMovie("id_wndHelp","wndHelp",Game.MESSAGE_DEPTH);
   centerWindow(wndHelp);
}
function onBtnMenuScores_click()
{
   this.attachMovie("id_wndScores","wndScores",Game.MESSAGE_DEPTH);
   centerWindow(wndScores);
}
function onBtnMenuQuit_click()
{
   this.attachMovie("id_wndAreYouShure","wndAreYouShure",Game.MESSAGE_DEPTH);
   centerWindow(wndAreYouShure);
}
function openRoundWindow()
{
   windowOpen = true;
   this.attachMovie("id_wndRound","wndRound",Game.MESSAGE_DEPTH);
   centerWindow(wndRound);
   wndRound.gotoAndPlay(Game.num_curr_round + 1);
}
function closeRoundWindow()
{
   windowOpen = false;
   clearInterval(idt_RoundWindow);
   wndRound.removeMovieClip();
}
function openRoundCompleteWindow()
{
   windowOpen = true;
   timer.stopTimer();
   clock.pendulum.stop();
   _root.timer.startTimeBonus();
   this.attachMovie("id_wndRoundComplete","wndRoundComplete",Game.MESSAGE_DEPTH);
   centerWindow(wndRoundComplete);
   endRoundSound.start();
   clearInterval(idt_RoundCompleteWindow);
}
function closeRoundCompleteWindow()
{
   windowOpen = false;
   clearInterval(idt_RoundCompleteWindow);
   wndRoundComplete.removeMovieClip();
}
function openShopWindow()
{
   trace("icecream?");
   clearInterval(idt_RoundCompleteWindow);
   closeRoundCompleteWindow();
   Game.beginNextRound();
}
function onBtnShopCancel_click()
{
   wndShop.removeMovieClip();
   Game.beginNextRound();
}
function openGameOverWindow()
{
   Game.bln_pause_game = true;
   timer.stopTimer();
   this.attachMovie("id_wndGameOver","wndGameOver",Game.MESSAGE_DEPTH);
   centerWindow(wndGameOver);
   if(Game.arrMovedFish.length == 0 && _root.Game.reelupFish.length < 1)
   {
      wndGameOver.gotoAndStop(2);
   }
   else
   {
      wndGameOver.gotoAndStop(1);
      _root.gameOverSound.start();
   }
   musicLoopSound.stop();
   idt_GameOverWindow = setInterval(Game,"afterGameOver",4000);
   Game.afterGameOver();
}
function closeGameOverWindow()
{
   clearInterval(idt_GameOverWindow);
   wndGameOver.removeMovieClip();
}
function centerWindow(a_wnd)
{
   a_wnd._x = 390;
   a_wnd._y = 310;
}
_parent.gameStart();
stop();
catchingFishSound = new Sound(this);
catching2FishSound = new Sound(this);
catching3FishSound = new Sound(this);
catching4FishSound = new Sound(this);
reelingInSound = new Sound(this);
fishIntoBoat = new Sound(this);
scoreSound = new Sound(this);
catchingFishSound.attachSound("catch_a_fish");
catching2FishSound.attachSound("catch_2_fish");
catching3FishSound.attachSound("catch_3_fish");
catching4FishSound.attachSound("catch_4_fish");
reelingInSound.attachSound("reeling_loop");
fishIntoBoat.attachSound("fish_out_of_water_into_boat");
scoreSound.attachSound("score_counting");
CGame.prototype.beginNextRound = function()
{
   var _loc1_ = this;
   _loc1_.reelupFish = new Array();
   _loc1_.num_curr_round = _loc1_.num_curr_round + 1;
   closeRoundCompleteWindow();
   openRoundWindow();
   _root.Game.blnJunkOn = false;
   _loc1_.arrMovedFish = new Array();
   _loc1_.arrMovedJunk = new Array();
   _loc1_.arrFishPriceTable = new Array({t:1,p:100},{t:2,p:200},{t:3,p:300},{t:4,p:400},{t:5,p:500});
   Player.displayScore();
   Boat.init();
};
CGame.prototype.preinitRound = function()
{
   var _loc1_ = this;
   trace("I GOT HERE ROUND SHOULD START");
   closeRoundWindow();
   if(!myPause)
   {
      _loc1_.bln_pause_game = false;
   }
   else
   {
      _loc1_.bln_pause_game = true;
   }
   _loc1_.distributeFishes();
   _loc1_.showPrices();
   _loc1_.KeyboardOn();
   _loc1_.startMoveFishes();
   if(!_loc1_.bln_pause_game)
   {
      trace("start game - no pause");
      timer.startTimer();
   }
   clock.pendulum.play();
};
CGame.prototype.KeyboardOn = function()
{
   var _loc1_ = this;
   _loc1_.ROOT.createEmptyMovieClip("Keyboard",_loc1_.KEYBOARD_DEPTH);
   _loc1_.ROOT.Keyboard.onEnterFrame = function()
   {
      if(!Game.bln_pause_game)
      {
         if(mc_hook._y <= Boat.HOOK_ORIGIN_POSITION)
         {
            Boat.bln_stop_stop = false;
         }
         if(!Key.isDown(40) && mc_hook._y > Boat.HOOK_ORIGIN_POSITION && !Boat.bln_move_hook_up && !Boat.bln_enable_hook_up && (!Boat.bln_enable_hook_stop || Boat.bln_stop_stop))
         {
            Boat.moveHookUpProcess();
         }
         else if(_root.Game.reelupFish.length <= 0 && !Boat.bln_stop_stop && !Boat.bln_move_hook_up)
         {
            Boat.stopFishing();
         }
         if(Key.isDown(38) && Boat.bln_enable_hook_up)
         {
            Boat.moveHookUp();
         }
         if(Key.isDown(38) && Boat.bln_enable_hook_stop)
         {
            Boat.bln_stop_stop = true;
         }
         if(Key.isDown(40))
         {
            if(Game.reelupFish.length < 1)
            {
               Boat.moveHookDown();
            }
         }
         if(Key.isDown(37))
         {
            Boat.move(-1);
         }
         if(Key.isDown(39))
         {
            Boat.move(1);
         }
         if(!Key.isDown(39) && !Key.isDown(37))
         {
            Boat.stopRow();
            Boat.stopEngine();
         }
      }
   };
};
CGame.prototype.KeyboardOff = function()
{
   this.ROOT.Keyboard.removeMovieClip();
};
CGame.prototype.addSchool = function(a_fish_type, a_fish_number, a_fish_price, a_min_speed, a_max_speed)
{
   var _loc2_ = this;
   var _loc3_;
   var _loc1_;
   _loc3_ = 0;
   while(_loc3_ < a_fish_number)
   {
      _loc1_ = _loc2_.ROOT.attachMovie("id_fish" + a_fish_type,"fish" + _loc2_.arrMovedFish.length,_loc2_.FISH_DEPTH + _loc2_.arrMovedFish.length);
      _loc1_.t = a_fish_type;
      _loc1_.mins = a_min_speed;
      _loc1_.maxs = a_max_speed;
      _loc1_._x = -200;
      _loc2_.arrMovedFish.push(_loc1_);
      _loc3_ = _loc3_ + 1;
   }
};
CGame.prototype.addJunk = function(a_fish_type, a_fish_number, a_fish_price, a_min_speed, a_max_speed)
{
   var _loc3_ = this;
   var _loc2_;
   var _loc1_;
   _loc2_ = 0;
   while(_loc2_ < a_fish_number)
   {
      _root.Game.blnJunkOn = false;
      _loc1_ = _loc3_.ROOT.attachMovie("id_junk","junk" + _loc2_,_loc3_.FISH_DEPTH + _loc3_.arrMovedFish.length + _loc2_);
      _loc1_.t = a_fish_type;
      _loc1_.mins = a_min_speed;
      _loc1_.maxs = a_max_speed;
      _loc1_._x = -200;
      _loc3_.arrMovedJunk.push(_loc1_);
      _loc2_ = _loc2_ + 1;
   }
};
CGame.prototype.showPrices = function()
{
   var _loc2_ = this;
   var _loc1_;
   _loc1_ = 0;
   while(_loc1_ < _loc2_.arrFishPriceTable.length)
   {
      _loc1_ = _loc1_ + 1;
   }
};
CGame.prototype.clearPrices = function()
{
};
CGame.prototype.distributeFishes = function()
{
   var _loc1_ = this;
   var i;
   var _loc2_;
   i = 0;
   var _loc3_;
   while(i < _loc1_.arrMovedFish.length)
   {
      _loc2_ = random(2) <= 0 ? -1 : 1;
      _loc3_ = _loc1_.arrMovedFish[i];
      if(_loc2_ > 0)
      {
         _loc3_.gotoAndStop("right");
      }
      else
      {
         _loc3_.gotoAndStop("left");
      }
      _loc3_._x = _loc1_.FISH_LEFT_BOUND + random(_loc1_.FISH_RIGHT_BOUND - _loc1_.FISH_LEFT_BOUND);
      _loc3_._y = _loc1_.FISH_TOP_BOUND + random(_loc1_.FISH_BOTTOM_BOUND - _loc1_.FISH_TOP_BOUND);
      _loc3_.delta_x = _loc2_ * (random(_loc3_.maxs) + _loc3_.mins) / 5;
      _loc2_ = random(2) <= 0 ? -1 : 1;
      _loc3_.delta_y = _loc2_ * (random(_loc1_.FISH_SPEED_Y) + 1) / 5;
      i++;
   }
   i = 0;
   while(i < _loc1_.arrMovedJunk.length)
   {
      _loc2_ = random(2) <= 0 ? -1 : 1;
      _loc3_ = _loc1_.arrMovedJunk[i];
      if(_loc2_ > 0)
      {
         _loc3_.gotoAndStop("right");
      }
      else
      {
         _loc3_.gotoAndStop("left");
      }
      _loc3_._x = _loc1_.FISH_LEFT_BOUND + random(_loc1_.FISH_RIGHT_BOUND - _loc1_.FISH_LEFT_BOUND);
      _loc3_._y = _loc1_.FISH_TOP_BOUND + random(_loc1_.FISH_BOTTOM_BOUND - _loc1_.FISH_TOP_BOUND);
      _loc3_.delta_x = _loc2_ * (random(_loc3_.maxs) + _loc3_.mins) / 5;
      _loc2_ = random(2) <= 0 ? -1 : 1;
      _loc3_.delta_y = _loc2_ * (random(_loc1_.FISH_SPEED_Y) + 1) / 5;
      i++;
   }
};
CGame.prototype.startMoveFishes = function()
{
   this.ROOT.createEmptyMovieClip("FishMoveControl",this.FISH_MOVE_CONTROL_DEPTH);
   this.ROOT.FishMoveControl.onEnterFrame = function()
   {
      var _loc2_;
      var _loc1_;
      var _loc3_;
      if(!Game.bln_pause_game)
      {
         var distance_x;
         _loc2_ = Game.arrMovedFish.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = Game.arrMovedFish[_loc2_];
            _loc1_._x += _loc1_.delta_x;
            _loc1_._y += _loc1_.delta_y;
            if(_loc1_._x > Game.FISH_RIGHT_BOUND)
            {
               _loc1_.gotoAndStop("left");
               _loc1_.delta_x = - _loc1_.delta_x;
            }
            if(_loc1_._x < Game.FISH_LEFT_BOUND)
            {
               _loc1_.gotoAndStop("right");
               _loc1_.delta_x = - _loc1_.delta_x;
            }
            if(_loc1_._y < Game.FISH_TOP_BOUND || _loc1_._y > Game.FISH_BOTTOM_BOUND)
            {
               _loc1_.delta_y = - _loc1_.delta_y;
            }
            distance_x = _loc1_._x - mc_hook._x;
            _loc3_ = _loc1_._y - mc_hook._y;
            if(_root.Game.blnJunkOn == false && distance_x * distance_x + _loc3_ * _loc3_ <= Game.CREEL_RADIUS)
            {
               Game.creelProcess(_loc1_);
               Game.arrMovedFish.splice(_loc2_,1);
            }
            _loc2_ = _loc2_ - 1;
         }
         var distance_x;
         _loc2_ = Game.arrMovedJunk.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = Game.arrMovedJunk[_loc2_];
            _loc1_._x += _loc1_.delta_x;
            _loc1_._y += _loc1_.delta_y;
            if(_loc1_._x > Game.FISH_RIGHT_BOUND)
            {
               _loc1_.gotoAndStop("left");
               _loc1_.delta_x = - _loc1_.delta_x;
            }
            if(_loc1_._x < Game.FISH_LEFT_BOUND)
            {
               _loc1_.gotoAndStop("right");
               _loc1_.delta_x = - _loc1_.delta_x;
            }
            if(_loc1_._y < Game.FISH_TOP_BOUND || _loc1_._y > Game.FISH_BOTTOM_BOUND)
            {
               _loc1_.delta_y = - _loc1_.delta_y;
            }
            distance_x = _loc1_._x - mc_hook._x;
            _loc3_ = _loc1_._y - mc_hook._y;
            if(_root.Game.blnJunkOn == false && distance_x * distance_x + _loc3_ * _loc3_ <= Game.CREEL_RADIUS + 300)
            {
               _root.Game.blnJunkOn = true;
               Game.creelProcess(_loc1_);
               Game.arrMovedJunk.splice(_loc2_,1);
            }
            _loc2_ = _loc2_ - 1;
         }
      }
   };
};
CGame.prototype.creelProcess = function(a_fish)
{
   Game.reelupFish.push(a_fish);
   creeledFishLength = Game.reelupFish.length;
   if(_root.Game.blnJunkOn == false && creeledFishLength > 1)
   {
      _root.bonusMsgMov._x = a_fish._x;
      _root.bonusMsgMov._y = a_fish._y;
      _root.bonusMsg = creeledFishLength + "X";
      _root.bonusMsgMov.gotoAndPlay(2);
      if(creeledFishLength < 5)
      {
         eval("_root.bonus" + creeledFishLength + "Sound").start();
      }
      else
      {
         _root.bonus4Sound.start();
      }
   }
   else if(_root.Game.blnJunkOn == false)
   {
      _root.catch_a_fish.start();
   }
   else
   {
      _root.caughtJunkSound.start();
   }
   Game.bln_creelProceed = true;
   Boat.moveHookUpProcess();
   mc_boat.mcMan1.gotoAndStop(2);
   mc_boat.mcMan1.line_in_hand.gotoAndStop(Boat.line_level);
   Boat.changeLinePosition(1);
   Boat.placeLine();
   if(a_fish.delta_x > 0)
   {
      a_fish.gotoAndStop("topLeft");
   }
   else
   {
      a_fish.gotoAndStop("topRight");
   }
   this.ROOT.createEmptyMovieClip("CreelProcess",this.CREEL_DEPTH);
   this.ROOT.CreelProcess.onEnterFrame = function()
   {
      var _loc1_ = _root;
      var _loc2_;
      var _loc3_;
      if(!Game.bln_pause_game)
      {
         if(_loc1_.blnReelingIn == false)
         {
            _loc1_.reelInFishSound.start(0,99);
            _loc1_.blnReelingIn = true;
         }
         count = 0;
         while(count < _loc1_.Game.reelupFish.length)
         {
            if(_loc1_.Game.reelupFish[count]._y > Game.LEVEL_UNDER_WATER)
            {
               _loc1_.Game.reelupFish[count]._x = mc_hook._x;
               _loc1_.Game.reelupFish[count]._y = mc_hook._y;
               if(_loc1_.Game.reelupFish[count]._y < 220 && !_loc1_.fishOutOfWaterSoundPlaying)
               {
                  _loc1_.fish_out_of_water_into_boat.start();
                  _loc1_.fishOutOfWaterSoundPlaying = true;
               }
            }
            else
            {
               _loc1_.fishOutOfWaterSoundPlaying = false;
               if(Game.bln_creelProceed)
               {
                  _loc2_ = _loc1_.Game.reelupFish.length;
                  counta = 0;
                  while(counta < _loc2_)
                  {
                     var theCreeledFish = _loc1_.Game.reelupFish[counta];
                     theCreeledFish.gotoAndPlay("toBoat");
                     _loc3_ = theCreeledFish.t;
                     if(_loc3_ < 6)
                     {
                        _loc3_ -= 1;
                        thepoints = _loc2_ * _loc1_.Game.arrFishPriceTable[_loc3_].p;
                        trace("leng" + _loc2_);
                        trace("theCreeledFish.t-1 " + _loc3_);
                        trace("Table " + _loc1_.Game.arrFishPriceTable);
                        trace("whole " + _loc1_.Game.arrFishPriceTable[0].p);
                        trace(thepoints);
                        if(!_loc1_.Game.blnJunkOn)
                        {
                           Player.addScore(thepoints);
                        }
                        _loc1_.addToLog("FishCaught: " + _loc2_ + " currentScore:" + Player.score + "\n");
                     }
                     else if(_loc1_.Player.score >= 100)
                     {
                        Player.addScore(-100);
                     }
                     else
                     {
                        _loc1_.Player.score = 0;
                        _loc1_.Player.displayScore();
                     }
                     Game.bln_creelProceed = false;
                     mc_boat.mcMan1.gotoAndStop(1);
                     mc_boat.mcMan1.line_in_hand.gotoAndStop(Boat.line_level);
                     Boat.changeLinePosition(0);
                     counta++;
                  }
                  break;
               }
            }
            count++;
         }
      }
   };
};
CGame.prototype.completeCreel = function()
{
   var _loc1_ = _root;
   var _loc3_ = this;
   var _loc2_ = _loc1_.Game.reelupFish.length;
   countb = 0;
   while(countb < _loc2_)
   {
      theCreeledFish = _loc1_.Game.reelupFish[countb];
      if(theCreeledFish.t < 6)
      {
         thepoints = _loc2_ * _loc3_.arrFishPriceTable[theCreeledFish.t - 1].p;
         trace("sect2 " + thepoints);
      }
      else
      {
         _loc1_.Player.displayScore();
      }
      theCreeledFish.removeMovieClip();
      countb++;
   }
   _loc1_.Game.reelupFish = new Array();
   CreelProcess.removeMovieClip();
   mc_boat.mcMan1.gotoAndStop(1);
   mc_boat.mcMan1.line_in_hand.gotoAndStop(Boat.line_level);
   Boat.changeLinePosition(0);
   Boat.placeLine();
   _loc1_.Game.blnJunkOn = false;
   if(_loc3_.arrMovedFish.length == 0)
   {
      _loc3_.bln_pause_game = true;
      _loc3_.roundComplete();
   }
};
CGame.prototype.roundComplete = function()
{
   var _loc1_ = this;
   i = 0;
   while(i < _loc1_.arrMovedJunk.length)
   {
      _loc1_.arrMovedJunk[i].removeMovieClip();
      i++;
   }
   _root.Game.arrMovedJunk = new Array();
   Boat.stopFishing();
   Boat.stopEngine();
   Boat.stopRow();
   _loc1_.clearPrices();
   if(_loc1_.num_curr_round >= _loc1_.ROUNDS)
   {
      _loc1_.gameOver();
   }
   else
   {
      _root.addToLog("finishedRound: " + num_curr_round + " currentScore:" + Player.score + "\n");
      openRoundCompleteWindow();
   }
};
CGame.prototype.gameOver = function()
{
   CreelProcess.removeMovieClip();
   mc_boat.mcHookUpProcess.removeMovieClip();
   Boat.stopFishing();
   Boat.stopEngine();
   Boat.stopRow();
   openGameOverWindow();
   this.clearPrices();
};
CGame.prototype.afterGameOver = function()
{
   var _loc2_ = this;
   var _loc3_ = _root;
   var _loc1_;
   creeledFish.removeMovieClip();
   closeGameOverWindow();
   _loc1_ = 0;
   while(_loc1_ < _loc2_.arrMovedFish.length)
   {
      _loc2_.arrMovedFish[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   var leng = _loc3_.Game.reelupFish.length;
   countb = 0;
   while(countb < leng)
   {
      theCreeledFish = _loc3_.Game.reelupFish[countb];
      theCreeledFish.removeMovieClip();
      countb++;
   }
   _loc3_.Game.reelupFish = new Array();
   _loc1_ = 0;
   while(_loc1_ < _loc2_.arrMovedJunk.length)
   {
      _loc2_.arrMovedJunk[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   _loc3_.Game.arrMovedJunk = new Array();
   CreelProcess.removeMovieClip();
   _loc3_.splunge = _loc3_.Player.score;
   gotoAndStop("gameOverFrame2");
   _parent.setScore(Player.score);
   _parent.gameOver(Player.score);
};
CGame.prototype.decreasePrices = function()
{
};
CPlayer.prototype.addScore = function(a_score)
{
   this.score += a_score;
   this.displayScore();
};
CPlayer.prototype.displayScore = function()
{
   var _loc1_ = this;
   var _loc2_ = "00000";
   _loc2_ = _loc2_.substr(0,5 - String(_loc1_.score).length) + _loc1_.score;
   txtScoreFront = _loc1_.score;
   txtScoreBack = _loc1_.score;
};
CBoat.prototype.init = function()
{
   var _loc1_ = this;
   _loc1_.stopEngine();
   _loc1_.stopRow();
   _loc1_.changeLinePosition(0);
   _loc1_.placeHook();
   _loc1_.placeLine();
   _loc1_.stopFishing();
   mc_boat.mcMan1.line_in_hand.gotoAndStop(_loc1_.line_level);
};
CBoat.prototype.startRow = function()
{
   mc_boat.mcMan2.play();
   this.bln_row_started = true;
   gasoline_indicator.gasText.text = 0;
};
CBoat.prototype.stopRow = function()
{
   mc_boat.mcMan2.gotoAndStop(1);
   this.bln_row_started = false;
};
CBoat.prototype.startFishing = function()
{
   mc_boat.mcMan1.stop();
   mc_boat.mcMan1.mc_fm1_hand_left.play();
   reeling_loop.start(0,99);
   _root.blnReelingIn = true;
   this.bln_fishing_started = true;
};
CBoat.prototype.stopFishing = function()
{
   mc_boat.mcMan1.stop();
   mc_boat.mcMan1.mc_fm1_hand_left.stop();
   _root.reeling_loop.stop();
   _root.blnReelingIn = false;
   this.bln_fishing_started = false;
};
CBoat.prototype.move = function(a_delta)
{
   var _loc1_ = this;
   var _loc2_ = mc_boat._x;
   _loc1_.spendGasoline(0.02 * _loc1_.SPEED_WITH_ENGINE);
   if(_loc1_.gasoline > 0)
   {
      _loc1_.speed = _loc1_.SPEED_WITH_ENGINE;
   }
   else
   {
      _loc1_.speed = _loc1_.SPEED_WITH_OAR;
   }
   _loc2_ += a_delta * _loc1_.speed;
   if(_loc2_ > _loc1_.LEFT_BOUND && _loc2_ < _loc1_.RIGHT_BOUND)
   {
      mc_boat._x = _loc2_;
      if(_loc1_.gasoline > 0)
      {
         if(!_loc1_.bln_engine_started)
         {
            _loc1_.startEngine();
         }
      }
      else
      {
         if(!_loc1_.bln_row_started)
         {
            _loc1_.startRow();
         }
         if(_loc1_.bln_engine_started)
         {
            _loc1_.stopEngine();
         }
      }
      _loc1_.placeLine();
   }
};
CBoat.prototype.spendGasoline = function(a_spend_gasoline)
{
   var _loc1_ = this;
   if(_loc1_.gasoline > 0)
   {
      if(_loc1_.gasoline < 0)
      {
         _loc1_.gasoline = 0;
      }
      gasoline_indicator.bar._x = 42 - (159 - 159 * _loc1_.gasoline / _loc1_.gasoline_capacity);
      gasoline_indicator.gasText.text = Math.floor(_loc1_.gasoline);
   }
   else
   {
      _loc1_.gasoline = 0;
   }
};
CBoat.prototype.startEngine = function()
{
   _root.moterOnSound.start(0,999);
   mc_boat.mc_boat_body.mc_engine.gotoAndPlay(1);
   mc_boat.mc_boat_body.mcRun.gotoAndPlay(2);
   this.bln_engine_started = true;
};
CBoat.prototype.stopEngine = function()
{
   _root.moterOnSound.stop();
   mc_boat.mc_boat_body.mc_engine.gotoAndStop(2);
   mc_boat.mc_boat_body.mcRun.gotoAndStop(1);
   this.bln_engine_started = false;
   gasoline_indicator.gasText.text = Math.floor(this.gasoline);
};
CBoat.prototype.placeLine = function()
{
   mc_line._x = mc_boat._x + this.line_delta_x;
   mc_line._y = mc_boat._y - this.line_delta_y;
   mc_hook._x = mc_line._x;
   mc_line._height = mc_hook._y - mc_line._y;
};
CBoat.prototype.changeLinePosition = function(a_switcher)
{
   var _loc1_ = this;
   switch(a_switcher)
   {
      case 0:
         _loc1_.line_delta_x = 165;
         _loc1_.line_delta_y = 80;
         break;
      case 1:
         _loc1_.line_delta_x = 145;
         _loc1_.line_delta_y = 67;
      default:
         return;
   }
};
CBoat.prototype.placeHook = function()
{
   mc_hook._x = mc_boat._x + 124;
   mc_hook._y = this.HOOK_ORIGIN_POSITION;
   this.bln_move_hook_up = false;
};
CBoat.prototype.moveHookDown = function()
{
   var _loc1_ = this;
   if(!_loc1_.bln_fishing_started)
   {
      _loc1_.startFishing();
   }
   if(!_loc1_.bln_move_hook_up)
   {
      if(!Game.bln_pause_game)
      {
         mc_hook._y += _loc1_.hook_speed;
         _loc1_.placeLine();
         if(mc_hook._y > _loc1_.HOOK_BOTTOM_POSITION)
         {
            _loc1_.moveHookUpProcess();
         }
      }
   }
};
CBoat.prototype.moveHookUp = function()
{
   var _loc1_ = this;
   if(!_loc1_.bln_fishing_started)
   {
      _loc1_.startFishing();
   }
   if(!_loc1_.bln_move_hook_up && mc_hook._y >= _loc1_.HOOK_ORIGIN_POSITION)
   {
      if(!Game.bln_pause_game)
      {
         mc_hook._y -= _loc1_.hook_speed;
         _loc1_.placeLine();
      }
   }
};
CBoat.prototype.moveHookUpProcess = function()
{
   this.bln_move_hook_up = true;
   mc_boat.createEmptyMovieClip("mcHookUpProcess",100);
   this.startFishing();
   mc_boat.mcHookUpProcess.onEnterFrame = function()
   {
      if(!Game.bln_pause_game)
      {
         if(mc_hook._y > Boat.HOOK_ORIGIN_POSITION)
         {
            mc_hook._y -= 5;
            Boat.placeLine();
         }
         else
         {
            Boat.stopFishing();
            mc_hook._y = Boat.HOOK_ORIGIN_POSITION;
            Boat.bln_move_hook_up = false;
            Boat.placeLine();
            mc_boat.mcHookUpProcess.removeMovieClip();
         }
      }
   };
};
if(a_spend_money > Player.score)
{
   openCantBuyWindow();
   return undefined;
}
Player.score -= a_spend_money;
Boat.gasoline = a_gasoline_select;
Boat.hook_speed = a_RUToBuy;
Boat.spendGasoline(0);
_root.Game.currentRU = a_RUToBuy;
switch(a_line_select)
{
   case 1:
      Boat.line_level = 2;
      Boat.bln_enable_hook_stop = false;
      Boat.bln_enable_hook_up = false;
      break;
   case 2:
      Boat.line_level = 3;
      Boat.bln_enable_hook_stop = true;
      Boat.bln_enable_hook_up = false;
      break;
   case 3:
      Boat.line_level = 4;
      Boat.bln_enable_hook_stop = false;
      Boat.bln_enable_hook_up = true;
}
Game.beginNextRound();
i = 0;
while(i < 25)
{
   this["fish" + i].removeMovieClip();
   i++;
}
this.attachMovie("id_panel","panel",1000);
panel._x = 320;
panel._y = 240;
gotoAndStop("intro");
play();
