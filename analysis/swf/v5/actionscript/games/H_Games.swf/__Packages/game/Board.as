class game.Board extends MovieClip
{
   var HERO_DEPTHS;
   var MONEY_START_DEPTHS;
   var POPUP_DEPTHS;
   var _cDM;
   var _cSoundManager;
   var _mcMyOwner;
   var _smcMyStage;
   var addPercent_bln;
   var add_bln;
   var blackPercent_num;
   var config_xml;
   var help_btn;
   var heroId_str;
   var hero_mc;
   var levelTime_num;
   var level_num;
   var lives_arr;
   var maxX_num;
   var minX_num;
   var minY_num;
   var moneyCnt_num;
   var moneyStep_num;
   var money_arr;
   var money_num;
   var mosev_bln;
   var onEnterFrame;
   var pause_bln;
   var popUp_mc;
   var rndLine_num;
   var speedAddCnt_num;
   var speedAddStep_num;
   var speedAdd_num;
   var speedDropStep_num;
   var speedDrop_num;
   var stepTime_num;
   var timer_mc;
   function Board(Void)
   {
      super();
   }
   function onInitialize()
   {
      this._cDM = game.DataManager.getInstance();
      this._mcMyOwner = game.GameView(this._parent);
      this._smcMyStage = game.Main.getInstance()._smcMyStage;
      this._cSoundManager = game.Main.getInstance()._cSoundManager;
      this.timer_mc = game.TimerClass(this._mcMyOwner.timer_mc);
      this._cSoundManager.attachSoundInLibrary("click",false,100);
      this._cSoundManager.attachSoundInLibrary("coin_ding",false,100);
      this._cSoundManager.attachSoundInLibrary("black_coin_ding",false,100);
      this.POPUP_DEPTHS = 100000;
      this.HERO_DEPTHS = 10;
      this.MONEY_START_DEPTHS = 50;
      this.level_num = 1;
      this.money_num = 10;
      this.moneyStep_num = 5;
      this.speedAdd_num = 100;
      this.speedAddStep_num = 20;
      this.speedDrop_num = 10;
      this.speedDropStep_num = 0.5;
      this.minX_num = 150;
      this.maxX_num = 650;
      this.minY_num = 550;
      this.rndLine_num = this.maxX_num - this.minX_num;
      this.levelTime_num = 30;
      this.stepTime_num = 2;
      this.blackPercent_num = 15;
      this.pause_bln = false;
      this.mosev_bln = true;
      this.money_arr = new Array();
      this.setNewTextFormatForField(this._mcMyOwner._stxScore);
      this.setNewTextFormatForField(this.timer_mc._sdtTimer);
      this.initEvent();
      this.attachMovie("popUp_mc","popUp_mc",this.POPUP_DEPTHS);
   }
   function parseXML(__xml)
   {
      var _loc2_ = this.config_xml.firstChild;
      this.heroId_str = _loc2_.attributes.hero_id;
      this.levelTime_num = Number(_loc2_.attributes.time);
      this.stepTime_num = Number(_loc2_.attributes.time_step);
      this.speedAdd_num = Number(_loc2_.attributes.add_coin_speed);
      this.speedAddStep_num = Number(_loc2_.attributes.add_coin_speed_step);
      this.speedDrop_num = Number(_loc2_.attributes.drop_coin_speed);
      this.speedDropStep_num = Number(_loc2_.attributes.drop_coin_speed_step);
      this.minX_num = Number(_loc2_.attributes.min_x);
      this.maxX_num = Number(_loc2_.attributes.max_x);
      this.rndLine_num = this.maxX_num - this.minX_num;
   }
   function startGame(Void)
   {
      this.popUp_mc.removeMovieClip();
      this._smcMyStage._parent.gameStart();
      this._smcMyStage._parent.changeMoney(-20);
      this._cDM.setScore(0);
      this.setScore(0);
      this.initLevel();
   }
   function setScore(__num)
   {
      if(this._cDM.getScore() + __num < 0)
      {
         __num = 0;
      }
      this._cDM.addToScore(__num);
      this._mcMyOwner.setScore(this._cDM.getScore());
   }
   function gameOver(Void)
   {
      trace("gameOver");
      delete this.onEnterFrame;
      this._smcMyStage._parent.gameOver(this._cDM.getScore());
      _global.setTimeout(this.hero_mc.walk_mc,"stop",100);
   }
   function leaveGame(Void)
   {
      this._smcMyStage._parent.leaveGame();
   }
   function gamePause(__bln)
   {
      this.pause_bln = __bln;
      if(__bln)
      {
         this.timer_mc.stopTimer();
      }
      else
      {
         this.timer_mc.startTimer();
      }
      _global.setTimeout(this.hero_mc.walk_mc,"stop",100);
   }
   function quitGame(Void)
   {
      this._cSoundManager.playSoundName("click");
      this._smcMyStage._parent.clickOnLeaveGame();
   }
   function onReset(Void)
   {
   }
   function setNewTextFormatForField(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function initEvent(Void)
   {
      this._smcMyStage.gamePause = function(__bln)
      {
      };
      this._smcMyStage.gamePause = game.DelegateX.create(this,this.gamePause);
      this.help_btn.onRelease = game.DelegateX.create(this._smcMyStage._parent,this._smcMyStage._parent.showHelp);
      this.onEnterFrame = game.DelegateX.create(this,this.onEnterFrameFunction);
   }
   function initHero(__bln)
   {
      if(__bln)
      {
         this._cSoundManager.playSoundName("click");
      }
      if(this._smcMyStage._parent.getMoney() - 20 < 0)
      {
         this.popUp_mc.gotoAndStop("no_money");
         return undefined;
      }
      var _loc2_ = this._smcMyStage._parent.getUserAvatar().id;
      if(_loc2_ == null)
      {
         _loc2_ = this.heroId_str != null ? this.heroId_str : "000000CF";
      }
      this.hero_mc = this.attachMovie("mc_" + _loc2_,"hero_mc",this.HERO_DEPTHS,{_x:400,_y:this.minY_num});
      this.startGame();
   }
   function initLevel(Void)
   {
      var _loc2_ = this.level_num - 1;
      this.money_num += this.moneyStep_num * _loc2_;
      this.speedAdd_num += this.speedAddStep_num * _loc2_;
      this.speedDrop_num += this.speedDropStep_num * _loc2_;
      this.money_arr.splice(0);
      this.add_bln = false;
      this.addPercent_bln = false;
      this.moneyCnt_num = 0;
      this.timer_mc.startNewCountDown(this.levelTime_num);
      this.addMoney();
   }
   function stopLevel(__type)
   {
      this.speedAddCnt_num = null;
      var _loc3_ = this.money_arr.length;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         this.money_arr.pop().removeMovieClip();
         _loc2_ = _loc2_ - 1;
      }
      var _loc4_ = this.attachMovie("popUp_mc","popUp_mc",this.POPUP_DEPTHS);
      if(__type == null)
      {
         this.level_num++;
      }
   }
   function minusLive(Void)
   {
      if(this.lives_arr.length == 0)
      {
         this.gameOver();
      }
      this.lives_arr.pop().removeMovieClip();
      this.stopLevel("live");
   }
   function onEnterFrameFunction(Void)
   {
      if(this.pause_bln)
      {
         return undefined;
      }
      if(this.speedAddCnt_num != null)
      {
         this.speedAddCnt_num += 33;
         if(this.speedAddCnt_num >= 500 - this.speedAdd_num)
         {
            this.addMoney();
         }
      }
      this.moveHero();
      this.dropMoney();
   }
   function checkMouse(Void)
   {
      if(this._xmouse > 700 && this._ymouse < 100)
      {
         if(!this.mosev_bln)
         {
            this.mosev_bln = true;
            Mouse.show();
         }
      }
      else if(!this.pause_bln && this.mosev_bln)
      {
         this.mosev_bln = false;
         Mouse.hide();
      }
   }
   function addMoney(Void)
   {
      this.speedAddCnt_num = null;
      var _loc2_ = this.minX_num + random(this.rndLine_num);
      var _loc7_ = Math.floor(100 / (random(this.blackPercent_num) + 1));
      var _loc6_ = !(this.moneyCnt_num != 0 && Math.floor(this.moneyCnt_num % Math.floor(100 / this.blackPercent_num)) == 0) ? "Gold" : "Black";
      var _loc3_ = this.attachMovie("money" + _loc6_ + "_mc",this.moneyCnt_num.toString() + "_mc",this.MONEY_START_DEPTHS + this.moneyCnt_num,{_x:_loc2_,_y:0,type_str:_loc6_});
      this.money_arr.push(_loc3_);
      this.moneyCnt_num++;
      if(!this.checkTime())
      {
         this.speedAddCnt_num = 0;
      }
   }
   function dropMoney(Void)
   {
      var _loc4_ = this.money_arr.length;
      var _loc3_ = _loc4_;
      var _loc2_;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.money_arr[_loc3_];
         if(_loc2_ != null)
         {
            _loc2_._y += this.speedDrop_num;
            if(_loc2_._y >= 300)
            {
               if(_loc2_._y >= this.minY_num)
               {
                  this.removeMoney(_loc2_);
                  return undefined;
               }
               if(_loc2_.hitTest(this.hero_mc.hit_mc))
               {
                  this.hero_mc.light_mc.gotoAndPlay(2);
                  if(_loc2_.type_str == "Gold")
                  {
                     this._cSoundManager.playSoundName("coin_ding");
                     this.setScore(1);
                  }
                  else
                  {
                     this._cSoundManager.playSoundName("black_coin_ding");
                     this.setScore(-10);
                  }
                  this.removeMoney(_loc2_);
               }
            }
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function removeMoney(__mc)
   {
      var _loc3_ = this.money_arr.length;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         if(this.money_arr[_loc2_] == __mc)
         {
            this.money_arr.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      __mc.removeMovieClip();
   }
   function moveHero(Void)
   {
      var _loc2_ = this._xmouse;
      if(_loc2_ < this.minX_num || _loc2_ > this.maxX_num)
      {
         _loc2_ = _loc2_ >= this.minX_num ? this.maxX_num : this.minX_num;
         this.hero_mc.walk_mc.stop();
      }
      if(this.hero_mc._x > _loc2_)
      {
         this.hero_mc._xscale = 100;
         this.hero_mc.walk_mc.play();
      }
      else if(this.hero_mc._x < _loc2_)
      {
         this.hero_mc._xscale = -100;
         this.hero_mc.walk_mc.play();
      }
      else
      {
         this.hero_mc.walk_mc.stop();
      }
      this.hero_mc._x = _loc2_;
   }
   function checkTime(Void)
   {
      var _loc2_ = Math.floor(this.timer_mc.getTime());
      if(_loc2_ <= 0)
      {
         this.timer_mc.setTime(0);
         this.gameOver();
         return true;
      }
      if(_loc2_ == 3 && !this.addPercent_bln)
      {
         this.blackPercent_num = 50;
         this.addPercent_bln = true;
      }
      if(_loc2_ % this.stepTime_num == 0 && _loc2_ != this.levelTime_num && !this.add_bln)
      {
         this.add_bln = true;
         this.speedAdd_num += this.speedAddStep_num;
         this.speedDrop_num += this.speedDropStep_num;
      }
      else if(_loc2_ % this.stepTime_num != 0)
      {
         this.add_bln = false;
      }
   }
   function getMessageById(__id)
   {
      return this._smcMyStage._parent.getMessage(__id);
   }
}
