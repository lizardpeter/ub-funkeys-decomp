class Main
{
   var key;
   static var GAME_PAUSED;
   function Main()
   {
      new Const();
      _root.FUNKEYS_LEFT = Const.FUNKEYS_LEFT;
      var _loc3_ = new Snd();
      this.appear();
      Helicopter.BUG1 = false;
      People.ARR_PUSHED = new Array();
      People.ARR_BITTY = new Array();
      People.NUM_PUSHED = 0;
      GAME_PAUSED = false;
   }
   function appear()
   {
      _root.attachMovie("scoringPanel","controlPanel",1001,{_x:100,_y:20});
      _root.newRound.swapDepths(50000);
      _root.newRoundStart.swapDepths(49998);
      _root.loseLife_mc.swapDepths(49999);
      _root.mcBg.rescueMc.swapDepths(10000);
      _root.controlPanel.helpButton.onRelease = function()
      {
         _parent.showHelp();
      };
      People.ARR_PUSHED.length = 0;
      People.ARR_BITTY.length = 0;
      People.NUM_PUSHED = 0;
      this.addTrixieHelicopter();
      _root.controlPanel.lifeBar.lifeBar.gotoAndStop(100);
      this.addPeoples(Const.numTotalPeoples);
      this.addEnemies(Const.numEnemies);
      KeyControl.arrangeClips();
      this.key = new KeyControl();
      _root.controlPanel.step = Const.numTotalPeoples;
      var _loc4_ = Const.numTotalPeoples + 1;
      while(_loc4_ <= 28)
      {
         _root.controlPanel.rescuedIndicator.heads["head" + _loc4_]._visible = false;
         _loc4_ = _loc4_ + 1;
      }
   }
   function addPeoples(numPeoples)
   {
      var _loc2_ = 0;
      while(_loc2_ < numPeoples)
      {
         _root.mcBg.attachMovie("funkey1","funkey" + _loc2_,300 + _loc2_,{_x:Const.getRand(300,Const.RESCUE_POINT - 100),_y:450 + Const.getRand(0,100),randomBitty:Const.ARR_BITTIES[Const.getRand(1,Const.ARR_BITTIES.length)]});
         _root.mcBg["funkey" + _loc2_].index = _loc2_;
         _root.mcBg["funkey" + _loc2_].setDepth();
         Const.ARR_PEOPLES.push(_root.mcBg["funkey" + _loc2_]);
         Const.ARR_PEOPLES[_loc2_].bittySelectionMc._visible = false;
         _loc2_ = _loc2_ + 1;
      }
   }
   function addEnemies(numPeoples)
   {
      var _loc2_ = 0;
      while(_loc2_ < numPeoples)
      {
         _root.mcBg.attachMovie("flyingEnemy","flyingEnemy" + _loc2_,500 + _loc2_,{_x:Const.getRand(500,Const.RESCUE_POINT - 100),_y:Const.getRand(50,FlyingEnemy.DISORDER_Y)});
         _root.mcBg["flyingEnemy" + _loc2_].index = _loc2_;
         _root.mcBg["flyingEnemy" + _loc2_].gotoAndPlay(Const.getRand(0,20));
         _root.mcBg["flyingEnemy" + _loc2_].laserMc._visible = false;
         _root.mcBg["flyingEnemy" + _loc2_].setDepth();
         Const.ARR_ENEMIES.push(_root.mcBg["flyingEnemy" + _loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addTrixieHelicopter()
   {
      _root.attachMovie("helicopter","helicopter",1000,{_x:500,_y:300});
   }
   function startNewLevel(_flag)
   {
      trace("start new level");
      People.ARR_PUSHED.length = 0;
      People.ARR_BITTY.length = 0;
      People.NUM_PUSHED = 0;
      endLevel();
      if(_flag)
      {
         this.calculateNewRound();
      }
      this.addTrixieHelicopter();
      this.addPeoples(Const.numTotalPeoples);
      this.addEnemies(Const.numEnemies);
      _root.FUNKEYS_LEFT = Const.numTotalPeoples;
      _root.controlPanel.step = Const.numTotalPeoples;
   }
   static function endLevel()
   {
      Helicopter.BUG1 = true;
      trace("end level");
      _root.controlPanel.rescuedIndicator.mask._x = -600;
      _root.controlPanel.lifeBar.lifeBar.gotoAndStop(100);
      var _loc2_ = 0;
      while(_loc2_ < Const.ARR_PEOPLES.length * 2)
      {
         gs.TweenLite.killTweensOf(Const.ARR_PEOPLES[_loc2_],true);
         Const.ARR_PEOPLES[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < Const.ARR_ENEMIES.length)
      {
         gs.TweenLite.killTweensOf(Const.ARR_ENEMIES[_loc2_],true);
         Const.ARR_ENEMIES[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      Const.ARR_PEOPLES.length = 0;
      Const.ARR_ENEMIES.length = 0;
      Const.GAME_START = false;
      _root.helicopter.removeMovieClip();
      _root.ceilMc.removeMovieClip();
      _root.simpleLine.removeMovieClip();
      Snd.stopSounds();
   }
   function calculateNewRound()
   {
      Helicopter.BUG1 = true;
      trace("calculate new round");
      Const.setScore(500);
      if(Const.NUM_ROUND == 5)
      {
         gameOver();
         return undefined;
      }
      Const.NUM_ROUND++;
      _root.NUM_ROUND = Const.NUM_ROUND;
      _root.NUM_ROUND_C = _root.NUM_ROUND - 1;
      Const.FUNKEYS_LEFT += 5;
      Const.numTotalPeoples += 5;
      People.applyFunkeysHead(Const.FUNKEYS_LEFT);
      _root.mcBg.gotoAndStop(Const.NUM_ROUND * 5);
      Const.NUM_ROUND_POINTS = Const.NUM_POINTS;
      Const.applyRandomColor(_root.mcBg.rescueMc);
      Const.applyRandomColor(_root.mcBg.bg.bg2.s1);
      Const.applyRandomColor(_root.mcBg.bg.bg2.s2);
      Const.applyRandomColor(_root.mcBg.bg.bg2.s3);
      Const.applyRandomColor(_root.mcBg.bg.bg2.s4);
      Const.applyRandomColor(_root.mcBg.bg.bg2.s5);
      Const.applyRandomColor(_root.mcBg.bg.bg1.s1);
      Const.applyRandomColor(_root.mcBg.bg.bg1.s2);
      Const.applyRandomColor(_root.mcBg.bg.bg1.s3);
      Const.applyRandomColor(_root.mcBg.bg.bg1.s4);
      Const.applyRandomColor(_root.mcBg.bg.bg1.s5);
      var _loc2_ = 1;
      while(_loc2_ <= Const.FUNKEYS_LEFT + 1)
      {
         _root.controlPanel.rescuedIndicator.heads["head" + _loc2_]._visible = true;
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = Const.FUNKEYS_LEFT + 1;
      while(_loc2_ <= 28)
      {
         _root.controlPanel.rescuedIndicator.heads["head" + _loc2_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
      _root.controlPanel.rescuedIndicator.gotoAndStop(Const.NUM_ROUND);
   }
   function __finish()
   {
   }
   static function pauseGame(_flag)
   {
      var _loc1_;
      if(_flag)
      {
         _loc1_ = 0;
         while(_loc1_ < Const.ARR_PEOPLES.length)
         {
            if(Const.ARR_PEOPLES[_loc1_]._x < Const.RESCUE_POINT)
            {
               gs.TweenLite.killTweensOf(Const.ARR_PEOPLES[_loc1_],false);
               Const.ARR_PEOPLES[_loc1_].__MOTION_STOPPED(Const.ARR_PEOPLES[_loc1_]);
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc1_ = 0;
         while(_loc1_ < Const.ARR_ENEMIES.length)
         {
            gs.TweenLite.to(Const.ARR_ENEMIES[_loc1_],1,{_x:Const.ARR_ENEMIES[_loc1_]._x + 1,_y:Const.ARR_ENEMIES[_loc1_]._y + 1,ease:mx.transitions.easing.None.easeIn});
            _loc1_ = _loc1_ + 1;
         }
         Const.GAME_START = false;
         GAME_PAUSED = true;
      }
      else
      {
         Const.GAME_START = true;
         GAME_PAUSED = false;
      }
   }
   static function stopGame()
   {
      var _loc1_ = 0;
      while(_loc1_ < Const.ARR_ENEMIES.length)
      {
         gs.TweenLite.to(Const.ARR_ENEMIES[_loc1_],1,{_x:Const.ARR_ENEMIES[_loc1_]._x + 1,ease:mx.transitions.easing.None.easeIn});
         _loc1_ = _loc1_ + 1;
      }
      Const.GAME_START = false;
   }
   static function gameOver()
   {
      _root.controlPanel.removeMovieClip();
      _root.mcBg.controlPanel.removeMovieClip();
      endLevel();
      Snd.gameOver.start();
      People.ARR_PUSHED = new Array();
      People.ARR_BITTY = new Array();
      People.NUM_PUSHED = 0;
      _parent.gameOver(Const.NUM_POINTS);
      trace("num points " + Const.NUM_POINTS);
      trace("game over");
   }
}
