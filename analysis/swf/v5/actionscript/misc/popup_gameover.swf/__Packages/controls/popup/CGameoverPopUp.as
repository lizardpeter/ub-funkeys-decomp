class controls.popup.CGameoverPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _currentframe;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _parent;
   var _visible;
   var _y;
   var addCoin_sfx;
   var addItem_sfx;
   var attachMovie;
   var container_mc;
   var event_arr;
   var frame;
   var game_cl;
   var game_preview_mc;
   var getNextHighestDepth;
   var gotoAndStop;
   var load_mc;
   var mpGameResult_array;
   var nAccessLevel;
   var nCoins;
   var nCoins2;
   var nLoadFrame;
   var nOppScore;
   var nPoints;
   var nPoints2;
   var nScore;
   var onEnterFrame;
   var sCoins;
   var sCoins2;
   var sGameId;
   var sLoadUrl;
   var sMessage;
   var sPoints;
   var sPoints2;
   var sResult;
   var sZone;
   var savedFunkey_obj;
   function CGameoverPopUp(Void)
   {
      super();
      this.init();
   }
   function initSound(Void)
   {
      this.attachMovie("soundfx_mc","addItem_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","addCoin_sfx",this.getNextHighestDepth());
      this.addItem_sfx.init("rec_item");
      this.addCoin_sfx.init("coin_ding");
   }
   function init()
   {
      this.sMessage = "";
      this.nPoints = 0;
      this.nCoins = 0;
      this.sPoints = "";
      this.sCoins = "";
      this.nPoints2 = 0;
      this.nCoins2 = 0;
      this.sPoints2 = "";
      this.sCoins2 = "";
      this.sLoadUrl = "";
      this.nLoadFrame = 1;
      this.mpGameResult_array = new Array(0.75,0.25,0.5,1,1,1,0.5,0.75,0.5,0.25);
      this.initSound();
      this.game_cl = this._mcPopup.oParams.__game;
      this.sZone = this.game_cl.sZone;
      this.sGameId = this.game_cl.sGameId;
      this.savedFunkey_obj = this.game_cl.getUserAvatar();
      this.nAccessLevel = this.game_cl.nAccessLevel;
      this.nScore = this._mcPopup.oParams.nScore;
      this.nOppScore = this._mcPopup.oParams.nOppScore;
      this.sResult = this._mcPopup.oParams.sResult;
      this.event_arr = new Array();
      if(this.game_cl.getGameMode() == "1")
      {
         this.event_arr.push({ord:10,obj:{s1:this.nScore,c1:0,s2:this.nOppScore,c2:0,r:this.sResult}});
      }
      else
      {
         this.event_arr.push({ord:7,obj:{s:this.nScore,c:0}});
      }
      if(this._mcRoot.update_mc == null)
      {
         if(this.game_cl.getGameMode() == "1")
         {
            this.conversion_mp(this.nScore,this.nOppScore,this.sResult);
         }
         else
         {
            CLogger.trace("SCORE BEFORE CONVERSION " + this.nScore);
            this.conversion(this.nScore);
         }
      }
      this.event_arr.sortOn("ord",Array.NUMERIC);
      this._aBtnLabels.leave_btn = this._MsgMng.getMsgById("label_leave");
      this._aBtnLabels.playAgain_btn = this._MsgMng.getMsgById("label_again");
      this._mcPopup._visible = true;
      if(this.game_cl._oGameData.as3 == "1")
      {
         this.nextScreen();
         return undefined;
      }
      var _loc3_ = utils.storages.CStaticStorage.getData("LOC");
      var _loc4_ = _loc3_ == null ? "game_over.png" : "game_over_" + _loc3_.toString() + ".png";
      this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_GAME")) + _loc4_;
      if(this._currentframe == 1)
      {
         this.loadElement(this.sLoadUrl,null);
      }
      else
      {
         this.gotoAndStop(1);
      }
      _global.setTimeout(this,"nextScreen",3000);
   }
   function nextScreen(Void)
   {
      if(this.event_arr.length == 0)
      {
         this._visible = false;
         return undefined;
      }
      var _loc19_ = this.event_arr.shift();
      if(_loc19_ == null)
      {
         return undefined;
      }
      var _loc11_ = _loc19_.ord;
      var _loc5_ = _loc19_.obj;
      var _loc18_ = _loc19_.cnt;
      CLogger.trace("CGameOverPopUp::nextScreen: " + _loc11_ + " obj.id=" + _loc5_.id + " cnt=" + _loc18_);
      this.game_preview_mc.removeMovieClip();
      var _loc20_;
      var _loc4_;
      var _loc10_;
      var _loc8_;
      var _loc6_;
      var _loc9_;
      var _loc7_;
      var _loc3_;
      var _loc21_;
      var _loc17_;
      switch(_loc11_)
      {
         case 2:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc5_.trophy.url;
            this.nLoadFrame = 5;
            this.sMessage = this._MsgMng.getMsgById("over_game_tr",[this.game_cl.sGameName]);
            this.nPoints = !(_loc5_.s == null || isNaN(_loc5_.s)) ? _loc5_.s : 0;
            this._User.addTrophy(_loc5_.trophy.id,this.nPoints,this.game_cl.sId);
            this.addItem_sfx.playSound(1);
            break;
         case 3:
            if(_loc5_ != null)
            {
               this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc5_.fill;
               this.nLoadFrame = _loc5_.id != "186a" ? _loc5_.frame : 8;
               _loc20_ = !(_loc5_.id == "132a" || _loc5_.id == "135a" || _loc5_.id == "141a" || _loc5_.id == "144a" || _loc5_.id == "145a" || _loc5_.id == "184a" || _loc5_.id == "185a" || _loc5_.id == "186a" || _loc5_.id == "187a" || _loc5_.id == "477a" || _loc5_.id == "478a" || _loc5_.id == "479a" || _loc5_.id == "480a") ? "THE" : "";
               this._User.addItem(_loc5_.id,_loc18_);
               this.addItem_sfx.playSound(1);
               if(_loc5_.id == "477a" || _loc5_.id == "478a" || _loc5_.id == "479a" || _loc5_.id == "480a")
               {
                  this._User.addMilestone("56",parseInt(_loc5_.id).toString());
                  this._mcPopupMng.showMilestonePopup("56",parseInt(_loc5_.id).toString());
               }
               this.sMessage = this._MsgMng.getMsgById("over_game_un_i",[_loc5_.name,_loc20_]);
            }
            else
            {
               this.sLoadUrl = null;
               this.nLoadFrame = null;
               this.attachMovie("game_preview_mc","game_preview_mc",this.getNextHighestDepth());
               this.game_preview_mc._x = -99;
               this.game_preview_mc._y = -23;
               this.setNewTextFormatForField(this.game_preview_mc.title_txt,"DefFont_bi");
               this.game_preview_mc.title_txt.text = this._MsgMng.getMsgById("game_" + this.game_cl.sId,[]);
               this.game_preview_mc.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_GAME")) + this.game_cl._oGameData.iconurl);
               this.sMessage = this._MsgMng.getMsgById("over_game_un",[]);
            }
            this._User.addGame(this.game_cl.sGameId,this.game_cl.sZone);
            break;
         case 4:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc5_.fill;
            this.nLoadFrame = _loc5_.id != "186a" ? _loc5_.frame : 8;
            this.sMessage = this._MsgMng.getMsgById("over_game_sit",[_loc5_.name]);
            CLogger.trace("!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
            CLogger.trace("obj.id = " + _loc5_.id);
            if(this.game_cl.sZone == "island")
            {
               this._User.addMilestone("11",this.game_cl.sGameId);
               this._mcPopupMng.showMilestonePopup("11",this.game_cl.sGameId);
            }
            else if(parseInt(_loc5_.id) == "410")
            {
               _loc4_ = this._User.getArtefact("dreamcatcher");
               _loc10_ = new Array("411a","411b","411c","411d");
               _loc8_ = 0;
               while(_loc8_ < _loc10_.length)
               {
                  _loc6_ = _loc10_[_loc8_];
                  _loc9_ = this._User.findItem(_loc6_);
                  if(_loc9_ != null && parseInt(_loc9_.attributes.total) > 0)
                  {
                     _loc7_ = false;
                     _loc3_ = 0;
                     while(_loc3_ < _loc4_.length)
                     {
                        if(_loc4_[_loc3_].attributes.item1 == _loc6_ || _loc4_[_loc3_].attributes.item2 == _loc6_)
                        {
                           _loc7_ = true;
                           break;
                        }
                        _loc3_ = _loc3_ + 1;
                     }
                     if(!_loc7_)
                     {
                        this._User.setArtefact("dreamcatcher",String(_loc4_.length + 1),{item2:_loc5_.id,item1:_loc6_,a:"1",zone:""});
                        if(_loc4_.length == 0 && this._User.findMilestone("28") == null)
                        {
                           this._User.addMilestone("28");
                           this._mcPopupMng.showMilestonePopup("28");
                        }
                        else
                        {
                           this.event_arr.unshift({ord:11,obj:{url:String(utils.storages.CStaticStorage.getData("PATH_MISC")) + "dreamcatcher.png"}});
                        }
                        _loc4_ = this._User.getArtefact("dreamcatcher");
                        this._mcRoot.toolBar_mc.showDreamcatcher(true);
                        break;
                     }
                  }
                  _loc8_ = _loc8_ + 1;
               }
            }
            else if(parseInt(_loc5_.id) == "411")
            {
               _loc4_ = this._User.getArtefact("dreamcatcher");
               _loc10_ = new Array("410a","410b","410c","410d");
               _loc8_ = 0;
               while(_loc8_ < _loc10_.length)
               {
                  _loc6_ = _loc10_[_loc8_];
                  _loc9_ = this._User.findItem(_loc6_);
                  if(_loc9_ != null && parseInt(_loc9_.attributes.total) > 0)
                  {
                     _loc7_ = false;
                     _loc3_ = 0;
                     while(_loc3_ < _loc4_.length)
                     {
                        if(_loc4_[_loc3_].attributes.item1 == _loc6_ || _loc4_[_loc3_].attributes.item2 == _loc6_)
                        {
                           _loc7_ = true;
                           break;
                        }
                        _loc3_ = _loc3_ + 1;
                     }
                     if(!_loc7_)
                     {
                        this._User.setArtefact("dreamcatcher",String(_loc4_.length + 1),{item2:_loc5_.id,item1:_loc6_,a:"1",zone:""});
                        if(_loc4_.length == 0 && this._User.findMilestone("28") == null)
                        {
                           this._User.addMilestone("28");
                           this._mcPopupMng.showMilestonePopup("28");
                        }
                        else
                        {
                           this.event_arr.unshift({ord:11,obj:{url:String(utils.storages.CStaticStorage.getData("PATH_MISC")) + "dreamcatcher.png"}});
                        }
                        _loc4_ = this._User.getArtefact("dreamcatcher");
                        this._mcRoot.toolBar_mc.showDreamcatcher(true);
                        break;
                     }
                  }
                  _loc8_ = _loc8_ + 1;
               }
            }
            else if(_loc5_.id == "477a" || _loc5_.id == "478a" || _loc5_.id == "479a" || _loc5_.id == "480a")
            {
               CLogger.trace("SHOW = " + _loc5_.id);
               this._User.addMilestone("56",parseInt(_loc5_.id).toString());
               this._mcPopupMng.showMilestonePopup("56",parseInt(_loc5_.id).toString());
            }
            this._User.addItem(_loc5_.id,_loc18_);
            this.addItem_sfx.playSound(1);
            break;
         case 5:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc5_.fill;
            this.nLoadFrame = _loc5_.frame;
            this.sMessage = this._MsgMng.getMsgById("over_game_it",[_loc5_.name]);
            this._User.addItem(_loc5_.id,_loc18_);
            this.addItem_sfx.playSound(1);
            break;
         case 6:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc5_.shardurl;
            this.nLoadFrame = null;
            this.sMessage = this._MsgMng.getMsgById("over_game_sh");
            this._User.addShard(this.game_cl.sGameId,this.game_cl.sZone);
            if(this.game_cl.sZone == "city" || this.game_cl.sZone == "lava" || this.game_cl.sZone == "space" || this.game_cl.sZone == "underwater")
            {
               if(this._User.getGemS1Count() >= 4)
               {
                  if(this._User.findMilestone("9") == null)
                  {
                     this._User.completeGame("1");
                     this._User.addMilestone("9");
                     this._mcPopupMng.showMilestonePopup("9");
                  }
               }
               else
               {
                  _loc21_ = this._User.getShardCount(this.game_cl.sZone);
                  _loc17_ = String(4 + _loc21_);
                  if(_loc17_ == "5" || _loc17_ == "6")
                  {
                     if(this._User.findMilestone(_loc17_) == null)
                     {
                        this._User.addMilestone(_loc17_,this.game_cl.sZone);
                        this._mcPopupMng.showMilestonePopup(_loc17_,this.game_cl.sZone);
                     }
                     else
                     {
                        this._User.addMilestone(_loc17_,this.game_cl.sZone);
                        this._mcPopupMng.showMilestonePopup(_loc17_,this.game_cl.sZone,null,null,null,"part");
                     }
                  }
                  else
                  {
                     this._User.addMilestone(_loc17_,this.game_cl.sZone);
                     this._mcPopupMng.showMilestonePopup(_loc17_,this.game_cl.sZone);
                  }
               }
            }
            break;
         case 7:
            this.sMessage = this._MsgMng.getMsgById("over_game_sm");
            this.nPoints = !(_loc5_.s == null || isNaN(_loc5_.s)) ? _loc5_.s : 0;
            this.nCoins = !(_loc5_.c == null || isNaN(_loc5_.c)) ? _loc5_.c : 0;
            this.sPoints = this._mcRoot.Format.triadFormatter(this.nPoints);
            this.sCoins = this._mcRoot.Format.triadFormatter(this.nCoins);
            if(this.nCoins > 0)
            {
               this._User.changeBalance(this.nCoins,"coins");
               this.addCoin_sfx.playSound(1);
            }
            this._User.updateHighScore(this.game_cl.sTrophyId,this.nPoints);
            break;
         case 8:
            this.sLoadUrl = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc5_.fill;
            this.nLoadFrame = _loc5_.id != "186a" ? _loc5_.frame : 8;
            this.sMessage = this._MsgMng.getMsgById("over_game_sit",[_loc5_.name]);
            this._User.addItem(_loc5_.id,_loc18_);
            this.addItem_sfx.playSound(1);
            break;
         case 9:
            this.sMessage = this._MsgMng.getMsgById("over_game_bonus",[_loc5_.c,_loc5_.name]);
            this._User.changeBalance(_loc5_.c,"coins");
            this.addCoin_sfx.playSound(1);
            break;
         case 10:
            this.sMessage = this._MsgMng.getMsgById("over_game_sm");
            this.nPoints = !(_loc5_.s1 == null || isNaN(_loc5_.s1)) ? _loc5_.s1 : 0;
            this.nCoins = !(_loc5_.c1 == null || isNaN(_loc5_.c1)) ? _loc5_.c1 : 0;
            this.sPoints = this._mcRoot.Format.triadFormatter(this.nPoints);
            this.sCoins = this._mcRoot.Format.triadFormatter(this.nCoins);
            this.nPoints2 = !(_loc5_.s2 == null || isNaN(_loc5_.s2)) ? _loc5_.s2 : 0;
            this.nCoins2 = !(_loc5_.c2 == null || isNaN(_loc5_.c2)) ? _loc5_.c2 : 0;
            this.sPoints2 = this._mcRoot.Format.triadFormatter(this.nPoints2);
            this.sCoins2 = this._mcRoot.Format.triadFormatter(this.nCoins2);
            if(this.nCoins > 0)
            {
               this._User.changeBalance(this.nCoins,"coins");
               this.addCoin_sfx.playSound(1);
            }
            this._User.updateHighScore(this.game_cl.sTrophyId,this.nPoints);
            _global.clearTimeout(this.game_cl._nPlayAgainTimeout);
            this.game_cl._nPlayAgainTimeout = _global.setTimeout(this.game_cl,"leaveGame",30000);
            break;
         case 11:
            this.sLoadUrl = _loc5_.url;
            this.nLoadFrame = null;
            this.sMessage = this._MsgMng.getMsgById("get_dreamcatcher");
            break;
         default:
            _global.setTimeout(this,"nextScreen",50);
            return undefined;
      }
      this.gotoAndStop(_loc11_);
   }
   function loadElement(__url, __frame)
   {
      CLogger.trace("CGameOverPopUp::loadElement:  " + __url + "  " + __frame);
      this.load_mc._visible = false;
      this.load_mc.container_mc.removeMovieClip();
      if(__url == null || __url == "")
      {
         return undefined;
      }
      this.load_mc.createEmptyMovieClip("container_mc",10);
      this.load_mc._y = 50;
      this.load_mc.frame = __frame;
      this.load_mc.container_mc.loadMovie(__url);
      this.load_mc.onEnterFrame = function()
      {
         var _loc2_;
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            if(this.frame != null && this.container_mc._currentframe != this.frame)
            {
               this.container_mc.gotoAndStop(this.frame);
               return undefined;
            }
            this.container_mc._x -= Math.round(this.container_mc._width / 2);
            this.container_mc._y -= Math.round(this.container_mc._height / 2);
            _loc2_ = this._parent.mes_txt._y + this._parent.mes_txt.textHeight;
            if(_loc2_ + this.container_mc._height < 145)
            {
               this._y = Math.round((145 + _loc2_) / 2);
            }
            else
            {
               this._y = Math.round(145 - this.container_mc._height / 2);
            }
            this._visible = true;
            delete this.onEnterFrame;
         }
      };
   }
   function setNewTextFormatForField(__txt, __font)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = __font != null ? __font : "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function conversion(__n)
   {
      CLogger.trace("CGameOverPopUp::conversion: usr=" + __n);
      var _loc14_ = this._User.saveGameScore(this.sZone,this.sGameId,__n);
      var _loc15_ = false;
      var _loc8_ = this._mcRoot.DataMng.getNormalFunkeyByName(this.savedFunkey_obj.name);
      var _loc13_ = __n;
      var _loc16_ = this.game_cl.conversion_array.length;
      var _loc3_ = 0;
      var _loc4_;
      var _loc5_;
      var _loc9_;
      var _loc10_;
      var _loc2_;
      var _loc6_;
      var _loc12_;
      var _loc11_;
      var _loc7_;
      while(_loc3_ < _loc16_)
      {
         _loc4_ = parseInt(this.game_cl.conversion_array[_loc3_].data.attributes.count);
         _loc4_ = !(_loc4_ == null || _loc4_ == "" || isNaN(_loc4_)) ? _loc4_ : 1;
         _loc5_ = this.game_cl.conversion_array[_loc3_].data.attributes.id;
         _loc9_ = this.game_cl.conversion_array[_loc3_].name;
         _loc10_ = this.game_cl.conversion_array[_loc3_].points;
         _loc2_ = this.game_cl.conversion_array[_loc3_].data.attributes.funkid;
         if(_loc9_ == "points-to-trophy")
         {
            if(_loc2_ == null || _loc2_ == _loc8_.id)
            {
               this.game_cl.sTrophyId = _loc5_;
            }
         }
         if(_loc9_ == "points-to-shard")
         {
            if(_loc14_ != null && _loc10_ > 0 && _loc14_ >= _loc10_ && (_loc2_ == null || _loc2_ == _loc8_.id) && this.nAccessLevel < 2)
            {
               if(_loc4_ > 0)
               {
                  if(_loc5_ == null || _loc5_ == "")
                  {
                     this.awardShard();
                  }
                  else
                  {
                     this.awardSpecialItem(_loc5_,_loc4_);
                  }
               }
            }
         }
         else if(_loc13_ >= _loc10_)
         {
            switch(_loc9_)
            {
               case "points-to-gameroom":
                  if((_loc2_ == null || _loc2_ == _loc8_.id) && this.nAccessLevel < 2)
                  {
                     this.unlockGameRoom(_loc5_,_loc4_);
                  }
                  break;
               case "points-to-trophy":
                  if((_loc2_ == null || _loc2_ == _loc8_.id) && this.nAccessLevel < 2)
                  {
                     this.awardTrophy(_loc5_);
                  }
                  break;
               case "points-to-item":
                  if((_loc2_ == null || _loc2_ == _loc8_.id) && this.nAccessLevel < 2)
                  {
                     this.awardItem(_loc5_,_loc4_);
                  }
                  break;
               case "points-to-coins":
                  if(!_loc15_)
                  {
                     if(this.game_cl.conversion_array[_loc3_].data.attributes.coins == "*")
                     {
                        _loc6_ = parseInt(this.game_cl.conversion_array[_loc3_].data.attributes.x);
                        _loc6_ = !isNaN(_loc6_) ? _loc6_ : 1;
                        _loc12_ = _loc13_;
                     }
                     else
                     {
                        _loc11_ = parseInt(this.game_cl.conversion_array[_loc3_].data.attributes.coins);
                        _loc12_ = !isNaN(_loc11_) ? _loc11_ : 0;
                        _loc7_ = parseInt(this.savedFunkey_obj.rarity);
                        _loc6_ = 1;
                        if(this.nAccessLevel == 3)
                        {
                           _loc6_ = 1;
                        }
                        else if(this.nAccessLevel == 2)
                        {
                           _loc6_ = 0;
                        }
                        else if(this.nAccessLevel == 1)
                        {
                           _loc6_ = _loc7_ != 2 ? (_loc7_ != 1 ? 2 : 3) : 4;
                        }
                        else
                        {
                           _loc6_ = _loc7_ != 2 ? (_loc7_ != 1 ? 1 : 1.5) : 2;
                        }
                     }
                     CLogger.trace("CGameOverPopUp::conversion: nAccessLevel=" + this.nAccessLevel);
                     CLogger.trace("CGameOverPopUp::conversion: nCoef=" + _loc6_);
                     this.awardCoins(Math.floor(_loc12_ * _loc6_));
                     _loc15_ = true;
                  }
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function conversion_mp(__n, __nOppScore, __result)
   {
      CLogger.trace("CGame::conversion_mp: usr=" + __n + " opp=" + __nOppScore + " res=" + __result);
      var _loc19_ = this._User.saveGameScore(this.sZone,this.sGameId,__n);
      var _loc20_ = false;
      var _loc15_ = this.game_cl.getOpponent();
      var _loc10_ = this._mcRoot.DataMng.getNormalFunkeyByName(this.savedFunkey_obj.name);
      var _loc24_;
      if(_loc15_.oAvatar != null && this.game_cl._oGameData.getAccess().length > 0)
      {
         _loc24_ = this._mcRoot.DataMng.getNormalFunkeyByName(_loc15_.oAvatar.name);
         if(_loc10_.id == _loc24_.id)
         {
            this.awardFunkeyBonus(20,_loc10_.name);
         }
      }
      var _loc18_ = __n;
      var _loc21_ = this.game_cl.conversion_array.length;
      var _loc9_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc13_;
      var _loc14_;
      var _loc2_;
      while(_loc9_ < _loc21_)
      {
         _loc3_ = parseInt(this.game_cl.conversion_array[_loc9_].data.attributes.count);
         _loc3_ = !(_loc3_ == null || _loc3_ == "") ? _loc3_ : 1;
         _loc4_ = this.game_cl.conversion_array[_loc9_].data.attributes.id;
         _loc13_ = this.game_cl.conversion_array[_loc9_].name;
         _loc14_ = this.game_cl.conversion_array[_loc9_].points;
         _loc2_ = this.game_cl.conversion_array[_loc9_].data.attributes.funkid;
         if(_loc13_ == "points-to-trophy")
         {
            if(_loc2_ == null || _loc2_ == _loc10_.id)
            {
               this.game_cl.sTrophyId = _loc4_;
            }
         }
         if(_loc13_ == "points-to-shard")
         {
            if(_loc3_ > 0 && _loc19_ != null && _loc14_ > 0 && _loc19_ >= _loc14_ && (_loc2_ == null || _loc2_ == _loc10_.id) && this.nAccessLevel < 2)
            {
               if(_loc4_ == null || _loc4_ == "")
               {
                  this.awardShard();
               }
               else
               {
                  this.awardSpecialItem(_loc4_,_loc3_);
               }
            }
         }
         else if(_loc18_ >= _loc14_ && this.nAccessLevel < 2)
         {
            switch(_loc13_)
            {
               case "points-to-gameroom":
                  if(_loc2_ == null || _loc2_ == _loc10_.id)
                  {
                     this.unlockGameRoom(_loc4_,_loc3_);
                  }
                  break;
               case "points-to-trophy":
                  if(_loc2_ == null || _loc2_ == _loc10_.id)
                  {
                     this.awardTrophy(_loc4_);
                  }
                  break;
               case "points-to-item":
                  if(_loc2_ == null || _loc2_ == _loc10_.id)
                  {
                     this.awardItem(_loc4_,_loc3_);
                  }
            }
         }
         _loc9_ = _loc9_ + 1;
      }
      _loc18_ = __n + __nOppScore;
      _loc9_ = 0;
      var _loc0_;
      var _loc16_;
      var _loc17_;
      var _loc12_;
      var _loc8_;
      var _loc6_;
      var _loc11_;
      var _loc7_;
      var _loc5_;
      while(_loc9_ < _loc21_)
      {
         if(_loc18_ >= this.game_cl.conversion_array[_loc9_].points)
         {
            if((_loc0_ = this.game_cl.conversion_array[_loc9_].name) === "points-to-coins")
            {
               if(!_loc20_)
               {
                  _loc16_ = parseInt(this.game_cl.conversion_array[_loc9_].data.attributes.coins);
                  _loc17_ = !isNaN(_loc16_) ? _loc16_ : 0;
                  _loc12_ = _loc17_ * this.mpGameResult_array[parseInt(__result)];
                  _loc8_ = parseInt(this.savedFunkey_obj.rarity);
                  _loc6_ = 1;
                  if(this.nAccessLevel == 3)
                  {
                     _loc6_ = 1;
                  }
                  else if(this.nAccessLevel == 2)
                  {
                     _loc6_ = 0;
                  }
                  else if(this.nAccessLevel == 1)
                  {
                     _loc6_ = _loc8_ != 2 ? (_loc8_ != 1 ? 2 : 3) : 4;
                  }
                  else
                  {
                     _loc6_ = _loc8_ != 2 ? (_loc8_ != 1 ? 1 : 1.5) : 2;
                  }
                  CLogger.trace("MP CONVERSION USER:: " + _loc8_ + "  " + _loc6_);
                  _loc12_ = Math.floor(_loc12_ * _loc6_);
                  _loc11_ = _loc17_ * (1 - this.mpGameResult_array[parseInt(__result)]);
                  _loc7_ = parseInt(_loc15_.oAvatar.rarity);
                  _loc5_ = 1;
                  if(_loc15_.al == 3)
                  {
                     _loc5_ = 1;
                  }
                  else if(_loc15_.al == 2)
                  {
                     _loc5_ = 0;
                  }
                  else if(_loc15_.al == 1)
                  {
                     _loc5_ = _loc7_ != 2 ? (_loc7_ != 1 ? 2 : 3) : 4;
                  }
                  else
                  {
                     _loc5_ = _loc7_ != 2 ? (_loc7_ != 1 ? 1 : 1.5) : 2;
                  }
                  CLogger.trace("MP CONVERSION OPPONENT:: " + _loc7_ + " coef:: " + _loc5_);
                  _loc11_ = Math.floor(_loc11_ * _loc5_);
                  this.awardMPCoins(_loc12_,_loc11_);
                  _loc20_ = true;
               }
            }
         }
         _loc9_ = _loc9_ + 1;
      }
   }
   function awardCoins(__n)
   {
      CLogger.trace("CGame::awardCoins:  " + __n);
      var _loc2_ = 0;
      while(_loc2_ < this.event_arr.length)
      {
         if(this.event_arr[_loc2_].ord == 7)
         {
            this.event_arr[_loc2_].obj.c = __n;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function awardMPCoins(__n1, __n2)
   {
      CLogger.trace("CGame::awardMPCoins:  " + __n1 + " | " + __n2);
      var _loc2_ = 0;
      while(_loc2_ < this.event_arr.length)
      {
         if(this.event_arr[_loc2_].ord == 10)
         {
            this.event_arr[_loc2_].obj.c1 = __n1;
            this.event_arr[_loc2_].obj.c2 = __n2;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function awardFunkeyBonus(__n, __name)
   {
      CLogger.trace("CGame::awardFunkeyBonus:  " + __n);
      this.event_arr.push({ord:9,obj:{c:__n,name:__name}});
   }
   function awardTrophy(__id)
   {
      CLogger.trace("CGame::awardTrophy: " + __id);
      var _loc3_ = this._User.findTrophy(__id);
      var _loc7_;
      if(_loc3_ == null)
      {
         _loc7_ = this._mcRoot.DataMng.getTrophyData(__id);
         if(_loc7_ != null)
         {
            this.event_arr.push({ord:2,obj:{trophy:_loc7_,s:this.nScore}});
         }
      }
   }
   function awardShard(Void)
   {
      CLogger.trace("CGame::awardShard: " + this.sZone);
      if(this._User.hasShard(this.sZone,this.sGameId))
      {
         return undefined;
      }
      if(this._User.getShardCount(this.sZone) >= 4)
      {
         return undefined;
      }
      var _loc2_ = this._mcRoot.DataMng.getGemData(this.sZone);
      if(_loc2_ != null)
      {
         this.event_arr.push({ord:6,obj:_loc2_});
      }
   }
   function awardItem(__id, __cnt)
   {
      CLogger.trace("CGame::awardItem: " + __id);
      var _loc2_ = this._mcRoot.DataMng.getItemData(__id);
      if(_loc2_ != null)
      {
         this.event_arr.push({ord:5,obj:_loc2_,cnt:__cnt});
      }
   }
   function unlockGameRoom(__id, __cnt)
   {
      CLogger.trace("CGame::unlockGameRoom: " + __id + " cnt=" + __cnt);
      var _loc2_;
      if(this._User.findGame(this.sGameId) == null)
      {
         _loc2_ = this._mcRoot.DataMng.getItemData(__id);
         this.event_arr.push({ord:3,obj:_loc2_,cnt:__cnt,spi:false});
      }
   }
   function awardSpecialItem(__id, __cnt)
   {
      CLogger.trace("CGame::awardSpecialItem: " + __id + " cnt=" + __cnt);
      if(this._User.findItem(__id) != null)
      {
         return undefined;
      }
      var _loc2_ = this._mcRoot.DataMng.getItemData(__id);
      if(_loc2_ != null)
      {
         this._User.addSpItem(this.sGameId,this.sZone);
         this.event_arr.push({ord:4,obj:_loc2_,cnt:__cnt,spi:true});
      }
   }
}
