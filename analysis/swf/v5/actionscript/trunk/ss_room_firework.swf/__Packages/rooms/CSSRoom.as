class rooms.CSSRoom extends CWalkScreen
{
   var BG_DEPTH;
   var BITTY_DEPTH;
   var FG_DEPTH;
   var HP_DEPTH;
   var TB_DEPTH;
   var _DataMng;
   var _parent;
   var _sSpecial;
   var access_array;
   var activateBots;
   var attachMovie;
   var awardItem;
   var bgMusicId_str;
   var bg_mc;
   var bittyStartNode;
   var bitty_mc;
   var bots_array;
   var click_sfx;
   var createGrid;
   var fg_mc;
   var gamePause;
   var grid_mc;
   var help_mc;
   var isActive;
   var loadBittyByte;
   var loading_array;
   var message_cl;
   var msg_fmt;
   var msg_txt;
   var music_mc;
   var nBotsQnt;
   var nShowMsgInterval;
   var nShowMsgTime;
   var onEnterFrame;
   var param_obj;
   var popupMng_mc;
   var popup_sfx;
   var root;
   var sId;
   var sType;
   var screen;
   var setAccess;
   var setSoundFXVolume;
   var toolBar_mc;
   var xmlData;
   var VERSION = "4.0.01";
   function CSSRoom()
   {
      super();
      this.VERSION = "4.0.01";
      this.BG_DEPTH = 150;
      this.FG_DEPTH = 500000;
      this.TB_DEPTH = 510000;
      this.HP_DEPTH = 520000;
      this.nShowMsgTime = 5000;
      this.sType = "ss_room";
      this.bgMusicId_str = "ssl";
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.activateBots(this.isActive);
      this.setMisic(this.isActive);
      if(this.isActive == true)
      {
         this.startAnimation();
      }
      else
      {
         this.stopAnimation();
      }
   }
   function setData(__obj)
   {
      this.param_obj = __obj;
      this.sId = this.param_obj.id;
      var _loc3_ = data.CSSRoomData(this.param_obj.data);
      this.xmlData = _loc3_.xmlData;
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"grid",true);
      this.createGrid(_loc5_);
      this.loadLayout();
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc2_.attributes.x),y:parseInt(_loc2_.attributes.y)};
      this.grid_mc.startTracePaths(new Array(this.bittyStartNode));
      this.initSounds();
      this.initMusic();
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         this._parent.initialized();
         return undefined;
      }
      this._sSpecial = this.xmlData.attributes.sp != null ? this.xmlData.attributes.sp : "0";
      var _loc6_ = _loc3_._xAccess;
      this.setAccess(_loc6_);
      this.nBotsQnt = utils.xml.CXMLUtils.getAttributeAsNumber(utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true),"cnt",0);
      this.onEnterFrame = this.checkLoading;
      this.toolBar_mc.help_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnHelp);
      this.msg_txt = this.toolBar_mc.msg_txt;
      this.msg_fmt = this.msg_txt.getTextFormat();
      this.msg_fmt.font = "DefFont_b";
      this.msg_txt.setTextFormat(this.msg_fmt);
      this.msg_txt.setNewTextFormat(this.msg_fmt);
      this.msg_txt.embedFonts = true;
   }
   function initMusic(Void)
   {
      var _loc2_ = this._DataMng.getMusicData(this.bgMusicId_str);
      if(_loc2_ != null)
      {
         this.music_mc.init(_loc2_.url);
         this.music_mc.setVolume(0);
      }
   }
   function setMisic(__bln)
   {
      this.music_mc.setVolume(!__bln ? 0 : this.root.User.getMusicVolume());
      var _loc2_;
      if(__bln)
      {
         this.music_mc.startMusic();
         _loc2_ = this.root.User.getMusicVolume();
         if(_loc2_ > 0)
         {
            this.setSoundFXVolume(_loc2_);
         }
      }
      else
      {
         this.music_mc.setVolume(0);
         this.setSoundFXVolume(0);
      }
   }
   function initSounds(Void)
   {
      super.initSounds();
   }
   function loadLayout(Void)
   {
      this.bg_mc = this.attachMovie("bg_mc","bg_mc",this.BG_DEPTH);
      this.fg_mc = this.attachMovie("fg_mc","fg_mc",this.FG_DEPTH);
      this.toolBar_mc = this.attachMovie("toolBar_mc","toolBar_mc",this.TB_DEPTH);
   }
   function checkLoading(Void)
   {
      var _loc5_ = this.loading_array.length;
      var _loc3_ = _loc5_ - 1;
      var _loc4_;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.loading_array[_loc3_];
         if(_loc4_.container_mc.getBytesLoaded() == _loc4_.container_mc.getBytesTotal())
         {
            this.loading_array.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.loading_array.length == 0 && this.grid_mc._bPathTraced)
      {
         this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
         this.initBots(this.nBotsQnt);
         _global.setTimeout(this,"onInitialize",2000);
         delete this.onEnterFrame;
      }
   }
   function onInitialize(Void)
   {
      this._parent.initialized();
      this.root.toolBar_mc._visible = false;
   }
   function initHint(Void)
   {
      this._parent.door_btn.addHint(this.message_cl.getMsgById("ss_room_exit"),this);
      this.toolBar_mc.help_btn.addHint(this.message_cl.getMsgById("label_help"),this);
   }
   function onShowScreen(__owner)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("ss_room_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.showMessage(_loc2_);
      }
      this.initHint();
      if(this.isActive)
      {
         this.setActive(this.isActive);
      }
   }
   function clickOnDoor(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"leaveRoom",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.leaveRoom();
      }
   }
   function accessDenied(__funkeyName, __gameName)
   {
      this.showMessage(this.message_cl.getMsgById("zn_access",[__funkeyName,__gameName]));
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function initBots(__n)
   {
      if(__n == null || __n == 0)
      {
         return undefined;
      }
      var _loc8_ = {x:this.grid_mc._x,y:this.grid_mc._y};
      var _loc9_ = {x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height};
      var _loc6_ = 0;
      var _loc7_;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc6_ < __n)
      {
         _loc7_ = this.getRandomBot();
         _loc3_ = this.attachMovie("bot_mc","bot" + _loc6_ + "_mc",this.BITTY_DEPTH + _loc6_ + 1,{data:_loc7_});
         _loc4_ = 0;
         while(true)
         {
            _loc2_ = this.grid_mc.getRandomNode(_loc8_,_loc9_);
            if(!(_loc2_ == null || this.bittyStartNode.x == _loc2_.x && this.bittyStartNode.y == _loc2_.y))
            {
               _loc5_ = this.grid_mc.pathFinder.getPath(_loc2_,this.bittyStartNode);
               _loc4_ = _loc4_ + 1;
               if(_loc5_.length > 0)
               {
                  this.grid_mc.moveToNode(_loc3_,_loc2_);
                  _loc3_.walking();
                  this.bots_array.push(_loc3_);
                  break;
               }
               if(_loc4_ > 30)
               {
                  break;
               }
            }
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function getRandomBot(Void)
   {
      var _loc5_ = this.access_array.slice();
      var _loc4_ = _loc5_.length;
      var _loc3_;
      var _loc2_;
      while(_loc4_ > 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc4_);
         _loc2_ = this._DataMng.getFunkeyData(_loc5_[_loc3_]);
         if(!_loc2_.mega)
         {
            if(_loc2_.special == "0")
            {
               return _loc2_;
            }
            if(_loc2_.special == this._sSpecial)
            {
               return _loc2_;
            }
         }
         _loc5_.splice(_loc3_,1);
         _loc4_ = _loc4_ - 1;
      }
      return null;
   }
   function startAnimation(Void)
   {
   }
   function stopAnimation(Void)
   {
   }
   function clickOnHelp(Void)
   {
      if(this.param_obj.data.help == "" || this.param_obj.data.help == null)
      {
         return undefined;
      }
      this.popup_sfx.playSound(1);
      this.attachMovie("help_mc","help_mc",this.HP_DEPTH);
      this.setDefaultFont(this.help_mc.howto_txt);
      this.setDefaultFont(this.help_mc.help_txt);
      this.help_mc.howto_txt.text = this.message_cl.getMsgById("ss_room_" + this.sId);
      this.help_mc.help_txt.text = this.param_obj.data.help;
      this.gamePause(true);
   }
   function hideHelp(Void)
   {
      this.click_sfx.playSound(1);
      this.help_mc.removeMovieClip();
      this.gamePause(false);
   }
   function setDefaultFont(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function showMessage(__msg, __time)
   {
      if(__msg == null)
      {
         return undefined;
      }
      __msg = __msg.toUpperCase();
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.setTextFormat(this.msg_fmt);
      this.msg_txt.setNewTextFormat(this.msg_fmt);
      this.msg_txt._y = 1;
      this.msg_txt.text = __msg;
      var _loc3_ = this.msg_txt.getTextFormat();
      var _loc2_ = _loc3_.size;
      while(_loc2_ >= 8)
      {
         if(this.msg_txt.textWidth <= this.msg_txt.width - 2)
         {
            break;
         }
         _loc3_.size--;
         this.msg_txt.setTextFormat(_loc3_);
         _loc2_ = _loc2_ - 1;
      }
      this.msg_txt._y += (this.msg_txt.height - 2 - this.msg_txt.textHeight) / 2;
      var _loc5_ = __time != null ? __time * 1000 : this.nShowMsgTime;
      this.nShowMsgInterval = setInterval(this,"clearMessage",_loc5_);
   }
   function clearMessage(Void)
   {
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.text = "";
   }
   function activeObject(__obj)
   {
      var _loc0_;
      if((_loc0_ = __obj.kind) === "questItem")
      {
         this.awardItem(__obj.sid);
         __obj.removeMovieClip();
      }
   }
   function onCloseScreen(Void)
   {
      this.root.toolBar_mc._visible = true;
      this.popupMng_mc.closeBlock();
      _global.setTimeout(this.root.QuestMng,"checkEvents",35,"enter");
   }
}
