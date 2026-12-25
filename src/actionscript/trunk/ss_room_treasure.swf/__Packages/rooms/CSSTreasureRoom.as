class rooms.CSSTreasureRoom extends rooms.CSSRoom
{
   function CSSTreasureRoom()
   {
      super();
   }
   function onInitialize() /*: 6 */
   {
      super.onInitialize();
      this.attachMovie("soundfx_mc", "goldCoinDing_snd", this.getNextHighestDepth());
      var _loc3_ = this.attachMovie("soundfx_mc", "blackCoinDing_snd", this.getNextHighestDepth());
      this.goldCoinDing_snd.init("gold_coin_ding", false);
      this.blackCoinDing_snd.init("black_coin_ding", false);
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
      this.attachMovie("timer_mc", "timer_mc", this.bg_mc.getDepth() + 1, {_x: 114, _y: 43});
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
      this.onEnterFrame = utils.delegate.DelegateX.create(this, this.onEnterFrameFunction);
   }
   function onEnterFrameFunction(Void)
   {
      if(this.pause_bln)
      {
         return;
      }
      if(this.speedAddCnt_num != null)
      {
         this.speedAddCnt_num++;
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
         return;
      }
      this.speedAddCnt_num = null;
      var _loc4_ = this.getRandomNode();
      var _loc3_ = this.grid_mc.getCrdForNode(_loc4_);
      var _loc8_ = Math.floor(100 / (random(this.blackPercent_num) + 1));
      var _loc7_ = this.moneyCnt_num != 0 && Math.floor(this.moneyCnt_num % Math.floor(100 / this.blackPercent_num)) == 0 ? "Black" : "Gold";
      var _loc2_ = this.attachMovie("money" + _loc7_ + "_mc", this.moneyCnt_num.toString() + "_mc", this.grid_mc.getDepthForNode(_loc4_) - 7, {_x: _loc3_.x, _y: 0, type_str: _loc7_, node: _loc4_, crd: _loc3_});
      this.money_arr.push(_loc2_);
      this.moneyCnt_num++;
      if(!this.checkTime())
      {
         this.speedAddCnt_num = 0;
      }
   }
   function getRandomNode(Void) /*: 8 0 */
   {
      var _loc4_ = this.grid_mc.getRandomNode({x: this.grid_mc._x, y: this.grid_mc._y}, {x: 800, y: 600}, true);
      var _loc5_ = this.money_arr.length;
      for(var _loc2_ = _loc5_; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.money_arr[_loc2_];
         if(_loc3_.node.x == _loc4_.x && _loc3_.node.y == _loc4_.y)
         {
            return this.getRandomNode();
         }
      }
      return _loc4_;
   }
   function dropMoney(Void)
   {
      var _loc5_ = this.money_arr.length;
      for(var _loc4_ = _loc5_; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.money_arr[_loc4_];
         if(_loc3_ == null)
         {
         }
         else
         {
            if(_loc3_.stop_bln == null)
            {
               _loc3_._y += this.speedDrop_num;
            }
            if(_loc3_._y < this.grid_mc._y)
            {
            }
            else
            {
               if(_loc3_.node.x == this.bitty_mc.node.x && _loc3_.node.y == this.bitty_mc.node.y)
               {
                  if(_loc3_._y <= this.bitty_mc._y + 50)
                  {
                     _loc3_.stop_bln = true;
                     this.pickUpCoin(_loc3_);
                     return;
                  }
               }
               if(_loc3_._y >= _loc3_.crd.y && _loc3_.stop_bln == null)
               {
                  _loc3_.stop_bln = true;
                  _loc3_._y = _loc3_.crd.y;
                  _loc3_.gotoAndStop("down");
                  _global.setTimeout(this, "removeMoney", 3000, _loc3_);
                  return;
               }
            }
         }
      }
   }
   function pickUpCoin(__mc)
   {
      if(__mc.type_str == "Gold")
      {
         _loc2_ = 3 + random(28);
         this.goldCoinDing_snd.playSound(1);
         this.user_cls.changeBalance(_loc2_, "coins");
         this.showMessage(this.message_cl.getMsgById("ss_treasure_add_coin", [_loc2_]));
      }
      else
      {
         _loc2_ = 1 + random(3);
         this.blackCoinDing_snd.playSound(1);
         this.user_cls.changeBalance(-_loc2_, "coins");
         this.showMessage(this.message_cl.getMsgById("ss_treasure_del_coin", [_loc2_]));
      }
      this.removeMoney(__mc);
   }
   function removeMoney(__mc)
   {
      var _loc3_ = this.money_arr.length;
      for(var _loc2_ = _loc3_; _loc2_ >= 0; _loc2_--)
      {
         if(this.money_arr[_loc2_] == __mc)
         {
            this.money_arr.splice(_loc2_, 1);
            break;
         }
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
