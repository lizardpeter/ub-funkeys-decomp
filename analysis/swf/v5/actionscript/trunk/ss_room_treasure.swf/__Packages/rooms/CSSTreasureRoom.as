class rooms.CSSTreasureRoom extends rooms.CSSRoom
{
   var BG_DEPTH;
   var MONEY_START_DEPTHS;
   var _parent;
   var addPercent_bln;
   var addSFXSound;
   var add_bln;
   var attachMovie;
   var bg_mc;
   var bitty_mc;
   var blackCoinDing_snd;
   var blackPercent_num;
   var gameOver_bln;
   var getNextHighestDepth;
   var goldCoinDing_snd;
   var grid_mc;
   var levelTime_num;
   var level_num;
   var message_cl;
   var moneyCnt_num;
   var money_arr;
   var onEnterFrame;
   var pause_bln;
   var popupMng_mc;
   var speedAddCnt_num;
   var speedAddStep_num;
   var speedAdd_num;
   var speedDropStep_num;
   var speedDrop_num;
   var stepTime_num;
   var timer_mc;
   var user_cls;
   function CSSTreasureRoom()
   {
      super();
   }
   function onInitialize()
   {
      super.onInitialize();
      this.attachMovie("soundfx_mc","goldCoinDing_snd",this.getNextHighestDepth());
      var _loc3_ = this.attachMovie("soundfx_mc","blackCoinDing_snd",this.getNextHighestDepth());
      this.goldCoinDing_snd.init("gold_coin_ding",false);
      this.blackCoinDing_snd.init("black_coin_ding",false);
      this.addSFXSound(this.goldCoinDing_snd);
      this.addSFXSound(this.blackCoinDing_snd);
      this.MONEY_START_DEPTHS = this.BG_DEPTH + 50;
      this.level_num = 1;
      this.speedAdd_num = 5;
      this.speedAddStep_num = 0;
      this.speedDrop_num = 10;
      this.speedDropStep_num = 0.5;
      this.levelTime_num = 120;
      this.stepTime_num = 2;
      this.blackPercent_num = 30;
      this.pause_bln = false;
      this.gameOver_bln = false;
      this.money_arr = new Array();
      this.attachMovie("timer_mc","timer_mc",this.bg_mc.getDepth() + 1,{_x:114,_y:43});
      this.setDefaultFont(this.timer_mc._sdtTimer);
      this.initEvent();
      this.startGame();
   }
   function startGame(Void)
   {
      var _loc2_ = this.level_num - 1;
      this.speedAdd_num += this.speedAddStep_num * _loc2_;
      this.speedDrop_num += this.speedDropStep_num * _loc2_;
      this.money_arr.splice(0);
      this.add_bln = false;
      this.addPercent_bln = false;
      this.moneyCnt_num = 0;
      this.timer_mc.startNewCountDown(this.levelTime_num);
      this.addMoney();
   }
   function gameOver(Void)
   {
      this.gameOver_bln = true;
      this.popupMng_mc.openBlock();
      this._parent.door_btn.onRelease();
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
   }
   function initEvent(Void)
   {
      this.onEnterFrame = utils.delegate.DelegateX.create(this,this.onEnterFrameFunction);
   }
   function onEnterFrameFunction(Void)
   {
      if(this.pause_bln)
      {
         return undefined;
      }
      if(this.speedAddCnt_num != null)
      {
         this.speedAddCnt_num = this.speedAddCnt_num + 1;
         if(this.speedAddCnt_num / 30 >= this.speedAdd_num)
         {
            this.addMoney();
         }
      }
      this.dropMoney();
   }
   function addMoney(Void)
   {
      if(this.gameOver_bln)
      {
         return undefined;
      }
      this.speedAddCnt_num = null;
      var _loc4_ = this.getRandomNode();
      var _loc3_ = this.grid_mc.getCrdForNode(_loc4_);
      var _loc8_ = Math.floor(100 / (random(this.blackPercent_num) + 1));
      var _loc7_ = !(this.moneyCnt_num != 0 && Math.floor(this.moneyCnt_num % Math.floor(100 / this.blackPercent_num)) == 0) ? "Gold" : "Black";
      var _loc2_ = this.attachMovie("money" + _loc7_ + "_mc",this.moneyCnt_num.toString() + "_mc",this.grid_mc.getDepthForNode(_loc4_) - 7,{_x:_loc3_.x,_y:0,type_str:_loc7_,node:_loc4_,crd:_loc3_});
      this.money_arr.push(_loc2_);
      this.moneyCnt_num = this.moneyCnt_num + 1;
      if(!this.checkTime())
      {
         this.speedAddCnt_num = 0;
      }
   }
   function getRandomNode(Void)
   {
      var _loc4_ = this.grid_mc.getRandomNode({x:this.grid_mc._x,y:this.grid_mc._y},{x:800,y:600},true);
      var _loc5_ = this.money_arr.length;
      var _loc2_ = _loc5_;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.money_arr[_loc2_];
         if(_loc3_.node.x == _loc4_.x && _loc3_.node.y == _loc4_.y)
         {
            return this.getRandomNode();
         }
         _loc2_ = _loc2_ - 1;
      }
      return _loc4_;
   }
   function dropMoney(Void)
   {
      var _loc5_ = this.money_arr.length;
      var _loc4_ = _loc5_;
      var _loc3_;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.money_arr[_loc4_];
         if(_loc3_ != null)
         {
            if(_loc3_.stop_bln == null)
            {
               _loc3_._y += this.speedDrop_num;
            }
            if(_loc3_._y >= this.grid_mc._y)
            {
               if(_loc3_.node.x == this.bitty_mc.node.x && _loc3_.node.y == this.bitty_mc.node.y)
               {
                  if(_loc3_._y <= this.bitty_mc._y + 50)
                  {
                     _loc3_.stop_bln = true;
                     this.pickUpCoin(_loc3_);
                     return undefined;
                  }
               }
               if(_loc3_._y >= _loc3_.crd.y && _loc3_.stop_bln == null)
               {
                  _loc3_.stop_bln = true;
                  _loc3_._y = _loc3_.crd.y;
                  _loc3_.gotoAndStop("down");
                  _global.setTimeout(this,"removeMoney",3000,_loc3_);
                  return undefined;
               }
            }
         }
         _loc4_ = _loc4_ - 1;
      }
   }
   function pickUpCoin(__mc)
   {
      var _loc2_;
      if(__mc.type_str == "Gold")
      {
         _loc2_ = 3 + random(28);
         this.goldCoinDing_snd.playSound(1);
         this.user_cls.changeBalance(_loc2_,"coins");
         this.showMessage(this.message_cl.getMsgById("ss_treasure_add_coin",[_loc2_]));
      }
      else
      {
         _loc2_ = 1 + random(3);
         this.blackCoinDing_snd.playSound(1);
         this.user_cls.changeBalance(- _loc2_,"coins");
         this.showMessage(this.message_cl.getMsgById("ss_treasure_del_coin",[_loc2_]));
      }
      this.removeMoney(__mc);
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
   function checkTime(Void)
   {
      var _loc2_ = Math.floor(this.timer_mc.getTime());
      if(_loc2_ <= 0)
      {
         this.timer_mc.setTime(0);
         this.gameOver();
         return true;
      }
   }
   function startAnimation(Void)
   {
      this.gamePause(false);
   }
   function stopAnimation(Void)
   {
      this.gamePause(true);
   }
}
