class controls.game_over.CGameOverScreen extends MovieClip
{
   var addCoin_sfx;
   var addItem_sfx;
   var container_mc;
   var event_arr;
   var frame;
   var game_cl;
   var load_mc;
   var message_cl;
   var onEnterFrame;
   var popup_cl;
   var root;
   var user_cl;
   var sMessage = "";
   var nPoints = 0;
   var nCoins = 0;
   var sPoints = "";
   var sCoins = "";
   var sLoadUrl = "";
   var nLoadFrame = 1;
   function CGameOverScreen(Void)
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.message_cl = this.root.MsgMng;
      this.popup_cl = this.root.popupMng_mc;
      this.user_cl = this.root.User;
      this.initSound();
   }
   function init(__arr)
   {
      if(this.game_cl == null)
      {
         this.game_cl = this._parent.game_mc;
      }
      this.event_arr = __arr.slice();
      this.event_arr.sortOn("ord",Array.NUMERIC);
      this.gotoAndStop(1);
      this._visible = true;
      _global.setTimeout(this,"nextScreen",3000);
   }
   function initSound(Void)
   {
      this.attachMovie("soundfx_mc","addItem_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","addCoin_sfx",this.getNextHighestDepth());
      this.addItem_sfx.init("rec_item");
      this.addCoin_sfx.init("coin_ding");
   }
   function nextScreen(Void)
   {
      if(this.event_arr.length == 0)
      {
         this._visible = false;
         return undefined;
      }
      var _loc6_ = this.event_arr.shift();
      if(_loc6_ == null)
      {
         return undefined;
      }
      var _loc5_ = _loc6_.ord;
      var _loc3_ = _loc6_.obj;
      CLogger.trace("CGameOverScreen::nextScreen: " + _loc5_);
      var _loc7_;
      var _loc8_;
      var _loc4_;
      switch(_loc5_)
      {
         case 2:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc3_.url;
            this.nLoadFrame = 5;
            this.sMessage = this.message_cl.getMsgById("over_game_tr",[this.game_cl.sGameName]);
            this.user_cl.addTrophy(_loc3_.id);
            this.addItem_sfx.playSound(1);
            break;
         case 3:
            if(_loc3_ != null)
            {
               this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc3_.fill;
               this.nLoadFrame = _loc3_.frame;
               _loc7_ = !(_loc3_.id == "132a" || _loc3_.id == "135a" || _loc3_.id == "141a" || _loc3_.id == "145a") ? "The" : "";
               this.user_cl.addItem(_loc3_.id,1);
               this.sMessage = this.message_cl.getMsgById("over_game_un_i",[_loc3_.name,_loc7_]);
               this.addItem_sfx.playSound(1);
            }
            else
            {
               this.sLoadUrl = null;
               this.nLoadFrame = 1;
               this.sMessage = this.message_cl.getMsgById("over_game_un",[]);
            }
            this.user_cl.addGame(this.game_cl.sGameId,this.game_cl.sZone);
            break;
         case 4:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc3_.fill;
            this.nLoadFrame = _loc3_.frame;
            this.sMessage = this.message_cl.getMsgById("over_game_it",[_loc3_.name]);
            this.user_cl.addItem(_loc3_.id,1);
            this.addItem_sfx.playSound(1);
            break;
         case 5:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc3_.shardurl;
            this.nLoadFrame = null;
            this.sMessage = this.message_cl.getMsgById("over_game_sh");
            this.user_cl.addShard(this.game_cl.sGameId,this.game_cl.sZone);
            if(this.user_cl.getGemCount() >= 4)
            {
               CLogger.trace("GameOver::getGemCount==4 this.user_cl.isGameCompleted=" + this.user_cl.isGameCompleted);
               if(this.user_cl.isGameCompleted == false)
               {
                  this.user_cl.completeGame();
                  this.popup_cl.openMilestonePopup("9",null,this.game_cl,"setActive",true);
               }
            }
            else
            {
               _loc8_ = this.user_cl.getShardCount(this.game_cl.sZone);
               _loc4_ = (4 + _loc8_).toString();
               if(_loc4_ == "5" || _loc4_ == "6")
               {
                  if(this.root.User.findMilestone(_loc4_) == null)
                  {
                     this.popup_cl.openMilestonePopup(_loc4_,this.game_cl.sZone,this.game_cl,"setActive",true);
                     this.root.User.addMilestone(_loc4_);
                  }
                  else
                  {
                     this.popup_cl.openMilestonePopup(_loc4_,this.game_cl.sZone,this.game_cl,"setActive",true,"part");
                  }
               }
               else
               {
                  this.popup_cl.openMilestonePopup(_loc4_,this.game_cl.sZone,this.game_cl,"setActive",true);
               }
            }
            break;
         case 6:
            this.sMessage = this.message_cl.getMsgById("over_game_sm");
            this.nPoints = !(_loc3_.s == null || isNaN(_loc3_.s)) ? _loc3_.s : 0;
            this.nCoins = !(_loc3_.c == null || isNaN(_loc3_.c)) ? _loc3_.c : 0;
            this.sPoints = this.root.Format.triadFormatter(this.nPoints);
            this.sCoins = this.root.Format.triadFormatter(this.nCoins);
            if(this.nCoins > 0)
            {
               this.user_cl.changeBalance(_loc3_.c);
               this.addCoin_sfx.playSound(1);
            }
            break;
         default:
            _global.setTimeout(this,"nextScreen",50);
            return undefined;
      }
      this.gotoAndStop(_loc5_);
   }
   function loadElement(__url, __frame)
   {
      CLogger.trace("CGameOverScreen::loadElement:  " + __url + "  " + __frame);
      this.load_mc._visible = false;
      this.load_mc.container_mc.removeMovieClip();
      if(__url == null || __url == "")
      {
         return undefined;
      }
      this.load_mc.createEmptyMovieClip("container_mc",10);
      this.load_mc.frame = __frame;
      this.load_mc.container_mc.loadMovie(__url);
      this.load_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            if(this.frame != null && this.container_mc._currentframe != this.frame)
            {
               this.container_mc.gotoAndStop(this.frame);
               return undefined;
            }
            this.container_mc._x -= this.container_mc._width / 2;
            this.container_mc._y -= this.container_mc._height / 2;
            this._visible = true;
            delete this.onEnterFrame;
         }
      };
   }
}
