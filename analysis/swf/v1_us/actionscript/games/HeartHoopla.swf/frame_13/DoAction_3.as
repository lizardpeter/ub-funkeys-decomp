function u_fStartGame()
{
   var _loc3_ = _global;
   g_fSetSoundOn();
   gameOff = false;
   dishFrame = 6;
   mcTimer.timerWarning = fTimerWarning;
   mcTimer.timesRunOut = GameOver;
   mcTimer.timeBonus = fTimeBonus;
   mcTimer.startTimer();
   g_blnGameStarted = true;
   g_blnPlayEnable = true;
   tail = new Vector2d(_loc3_.myPandaGame.arw._x,_loc3_.myPandaGame.arw._y);
   _loc3_.myPandaGame.parent_b1._visible = false;
   _loc3_.myPandaGame.parent_b2._visible = false;
   _loc3_.myPandaGame.parent_b3._visible = false;
   _loc3_.myPandaGame.parent_b4._visible = false;
   _loc3_.myPandaGame.parent_b5._visible = false;
   _loc3_.myPandaGame.parent_b6._visible = false;
   _loc3_.myPandaGame.parent_b7._visible = false;
   _loc3_.myPandaGame.fld.globalToLocal(tail);
   var _loc2_ = 0;
   while(_loc2_ < n_rows + 2)
   {
      a[_loc2_] = new Array(n_columns);
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < n_rows + 2)
   {
      _loc1_ = 0;
      while(_loc1_ < n_columns + 2)
      {
         a[_loc2_][_loc1_] = new Object();
         a[_loc2_][_loc1_].sel = new Boolean(false);
         a[_loc2_][_loc1_].free = new Boolean(true);
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   arw.g_b.gotoAndStop(1);
   var arr_ball = new Array();
   bb1 = false;
   bb2 = false;
   bb3 = false;
   bomb1.theBomb._visible = true;
   bomb2.theBomb._visible = true;
   bomb3.theBomb._visible = true;
   restart_init(current_level);
   state = false;
   _loc3_.myPandaGame.attachMovie("shotWallWindow","shtWllWnd",110000);
   _loc3_.myPandaGame.shtWllWnd._x = 175;
   _loc3_.myPandaGame.shtWllWnd._y = 150;
   _loc3_.myPandaGame.colorWall.body.play();
   initBomb = function()
   {
      bombLoaded = true;
      removeMovieClip("_global.myPandaGame.ball" + ready_col + ready_id);
      ready_col = 7;
      arw.g_b.g_b2.nextBall.gotoAndStop(ready_col + 1);
      cur_frm = ready_col + 1;
      var _loc1_ = ready_col;
      duplicateMovieClip("_global.myPandaGame.parent_b" + _loc1_,"ball" + _loc1_ + id,16384 + id);
      setProperty("ball" + _loc1_ + id, _X, v.x);
      setProperty("ball" + _loc1_ + id, _Y, v.y);
      setProperty("ball" + _loc1_ + id, _visible, false);
      ready_id = id;
      id++;
      setProperty("_global.myPandaGame.ball" + ready_col + ready_id, _X, _global.myPandaGame.arw._x);
      setProperty("_global.myPandaGame.ball" + ready_col + ready_id, _Y, _global.myPandaGame.arw._y);
      arr_ball.push("ball" + _loc1_ + id);
   };
}
function u_fInitGame()
{
   blnGameStart = true;
   numOriginalSeed = g_numRandomSeed;
   _global.myPandaGame._nextLevel = function()
   {
      removeMovieClip("shtWllWnd");
      state = true;
      _global.myPandaGame._nextLevel = function()
      {
         removeMovieClip("nxtLev");
         restart_init(current_level + 1);
         state = true;
      };
   };
   numGameWidth = 490;
   numGameHeight = 450;
   messageDepth = 50000;
   numOriginalSeed = g_numRandomSeed;
   record_table_script_url = "rt.jsp";
   currentPreview = "";
   dt = 0.03333333333333333;
   blnGameStart;
   numColors = 6;
   ball_speed = 300;
   one_pnts = 10;
   pointsPerEgg = 0;
   diameter = 30;
   q_diameter = diameter * diameter;
   square = 32;
   n_rows = 20;
   n_columns = 10;
   c_n_rows = 8;
   pnts = 0;
   cur_frm = 0;
   ready_id = null;
   ready_col = null;
   next_id = null;
   next_col = null;
   max_try = 5;
   cur_try = 0;
   pnts = 0;
   current_level = 1;
   gameover_v = false;
   playSound = true;
   bb1 = false;
   bb2 = false;
   bb3 = false;
   bombLoaded = false;
   u_fInitSounds();
}
function u_fInitSounds()
{
   var _loc1_ = this;
   sndClick = new Sound("soundClip");
   sndClick.attachSound("Button_Click");
   sndTimerWarning = new Sound(_loc1_);
   sndTimerWarning.attachSound("Timer_Warning");
   var _loc2_ = "";
   sndFire = new Sound(_loc1_);
   sndFire.attachSound("FireSound");
   sndBomb = new Sound(_loc1_);
   sndBomb.attachSound("BombSound");
   sndPop = new Sound(_loc1_);
   sndPop.attachSound("hit_no_match");
   sndRoller = new Sound(_loc1_);
   sndRoller.attachSound("RollerSound");
   sndGameOver = new Sound(_loc1_);
   sndGameOver.attachSound("GameOverSound");
   sndNextLine = new Sound(_loc1_);
   sndNextLine.attachSound("NextLineSound");
   sndNextLevel = new Sound(_loc1_);
   sndNextLevel.attachSound("complete_level");
   sndWallBounce = new Sound(_loc1_);
   sndWallBounce.attachSound("heart_bounce_off_bamboo");
   sndNewGame = new Sound(_loc1_);
   sndNewGame.attachSound("NewGameSound");
   sndPlateClick = new Sound(_loc1_);
   sndPlateClick.attachSound("PlateClickSound");
   fire_s = new Sound(_global.myPandaGame);
   fire_s.attachSound("throw");
   fire_s.setVolume(40);
   remove_s = new Sound(_global.myPandaGame);
   remove_s.attachSound("match_4_or_more");
   _loc2_ = "Sound Off";
}
function u_fPreopenOptions()
{
   mcOptions.setBoard2d(blnLayout2d);
   mcOptions.setAnimation(blnAnimation);
}
function u_fChangeOptions()
{
   blnAnimation = mcOptions.blnAnimation;
   if(blnLayout2d != mcOptions.blnLayout2d)
   {
      blnLayout2d = mcOptions.blnLayout2d;
      fChangeLayout();
   }
}
function u_fGameOver(a_winnerid, a_reason)
{
   g_fSetSoundOff();
   gameOff = true;
   sndRoller.stop();
   sndGameOver.start();
   pointsPerEgg = 0;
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
   removeMovieClip(arw);
   gameover_v = true;
   mcAvatar.setScore(_global.myPandaGame.pnts);
   _parent.gameOver(_global.myPandaGame.pnts);
}
function u_fInitPracticeGame()
{
   if(g_blnStandAloneGame)
   {
      g_objUser.blnActive = true;
      g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
      numTotalTime = 600;
      mcTimer.setTimer(numTotalTime);
      u_fInitGame();
      mcAvatar.setScore(0);
   }
   else
   {
      g_objSAOptions.addItem("Time Limit","1","integernumeric","normal",new Array({name:"MinValue",value:1},{name:"MaxValue",value:10}));
      g_objSAOptions.addItem("Game Number","1","randomseed","hidden",new Array({name:"MinValue",value:1},{name:"MaxValue",value:256000}));
   }
}
function u_fXMLPracticeOptions(a_xmlPacket)
{
   numTotalTime = g_numGameTime;
}
function u_fRemoveGameClips()
{
   mcError.removeMovieClip();
   mcGameOver.removeMovieClip();
   mcResign.removeMovieClip();
   mcHelp.removeMovieClip();
   mcGameEndBack.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      unloadMovie(mcGameEnd);
      mcGameEnd.removeMovieClip();
   }
   removeMovieClip(arw);
}
