class rooms.CElevatorRoom extends MovieClip
{
   function CElevatorRoom() /*: 6 */
   {
      super();
      this.room_obj = {id: "lobby"};
      this.sType = "ssl_elevator";
      this.soundsFX_array = new Array();
      this.isActive = true;
      this.isVisible = true;
      this.msg_fmt = this.lift_mc.info_txt.getTextFormat();
      this.msg_fmt.font = "DefFont_b";
      this.msg_crd = {x: this.lift_mc.info_txt._x, y: this.lift_mc.info_txt._y};
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.music_mc.setVolume(__flag ? this.root_mc.User.getMusicVolume() : 0);
      if(this.isActive)
      {
         this.music_mc.startMusic();
         _loc2_ = this.root_mc.User.getMusicVolume();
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
   function setVisible(__flag)
   {
      this.isVisible = __flag;
   }
   function addSFXSound(__snd)
   {
      this.soundsFX_array.push(__snd);
   }
   function setSoundFXVolume(__n)
   {
      var _loc3_ = this.soundsFX_array.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.soundsFX_array[_loc2_] != null)
         {
            this.soundsFX_array[_loc2_].setVolume(__n);
         }
      }
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc", "liftGo_snd", this.getNextHighestDepth()).init("liftGo_snd", false);
      this.attachMovie("soundfx_mc", "liftOpen_snd", this.getNextHighestDepth()).init("liftOpen_snd", false);
      this.addSFXSound(this.liftGo_snd);
      this.addSFXSound(this.liftOpen_snd);
   }
   function onShowScreen(__owner)
   {
      if(this.isActive)
      {
         this.setActive(this.isActive);
      }
   }
   function setData(__obj)
   {
      this.init_obj = __obj;
      this.screen_mc = <CScreen>(this._parent._parent);
      this.root_mc = this.screen_mc.root;
      this.message_cls = this.screen_mc.root.MsgMng;
      this.user_cls = this.root_mc.User;
      this.music_mc = this.attachMovie("music_mc", "music_mc", this.getNextHighestDepth());
      var _loc2_ = this.user_cls._DataMng.getMusicData("ssl");
      if(_loc2_ != null)
      {
         this.music_mc.init(_loc2_.url);
      }
      this._parent.initialized();
      this.initPanelBtn();
      var _loc3_ = this.message_cls.getMsgById("ssl_elevator_welcome");
      if(_loc3_ != null)
      {
         this.root_mc.toolBar_mc.showMessage(_loc3_);
      }
      this.initSounds();
      this.onShowScreen();
   }
   function initPanelBtn(Void)
   {
      var _loc5_ = this.user_cls.getArtefact("keystone");
      for(var _loc2_ = 0; _loc2_ < 27; _loc2_++)
      {
         this["btn_" + _loc2_.toString() + "_mc"].addHint(this.message_cls.getMsgById("ssl_elevator_en_btn_block_hint"));
      }
      for(_loc2_ = 0; _loc2_ < _loc5_.length; _loc2_++)
      {
         _loc6_ = _loc5_[_loc2_].attributes.rid;
         _loc4_ = this["btn_" + _loc2_.toString() + "_mc"];
         _loc3_ = this["room_" + _loc2_.toString() + "_btn"];
         if(_loc3_ == null)
         {
            _loc3_ = this.attachMovie("room_btn", "room_" + _loc2_.toString() + "_btn", this.getNextHighestDepth());
            _loc3_._x = _loc4_._x;
            _loc3_._y = _loc4_._y;
            _loc3_.id = _loc6_;
            _loc4_.delHint();
            this.updateLiftBtn(_loc2_, _loc5_[_loc2_]);
         }
      }
      this.lift_mc.lobby_btn.addHint(this.message_cls.getMsgById("ssl_elevator_leave"));
   }
   function updateLiftBtn(__i, __xml) /*: 9 5 6 */
   {
      var _loc2_ = __xml.attributes.rid;
      var _loc4_ = this["btn_" + __i.toString() + "_mc"];
      var _loc3_ = this["room_" + __i.toString() + "_btn"];
      _loc4_.gotoAndStop(_loc2_ == null || _loc2_ == "" ? "enable" : "use");
      _loc4_.delHint();
      _loc3_.addHint(this.message_cls.getMsgById(_loc2_ == null || _loc2_ == "" ? "ssl_elevator_en_btn_hint" : "ss_room_" + _loc2_));
      delete [_loc3_.onRelease];
      _loc3_.onRelease = utils.delegate.DelegateX.create(this, this.onLiftBtnRelease, {i: __i, xml: __xml});
   }
   function onLobbyRelease(Void)
   {
      this.startLift("lobby", "lobby");
   }
   function onDoorBtnClick(Void)
   {
      if(this.room_obj.id == "lobby")
      {
         this.leaveRoom();
      }
      else
      {
         _loc4_ = this.room_obj.ks_xml.attributes.time == null || this.room_obj.ks_xml.attributes.time == "" ? 0 : 1;
         this.room_obj.ks_xml.attributes.time = this.getCurrDate();
         this.root_mc.screenMng_mc.openNewScreen("ss_room_" + this.room_obj.id, {id: this.room_obj.id, is_first: _loc4_, data: this.user_cls._DataMng.getSSRoomData(this.room_obj.id)});
      }
   }
   function onLiftBtnRelease(__obj)
   {
      var _loc2_ = __obj.xml.attributes.rid;
      if(_loc2_ == null || _loc2_ == "")
      {
         this.root_mc.popupMng_mc.openPopup("small", this.message_cls.getMsgById("ssl_elevator_use_ks"), 0, this, "selectRoom", __obj);
         return;
      }
      this.startLift(_loc2_, null, __obj);
   }
   function selectRoom(__obj) /*: 7 2 */
   {
      var _loc4_ = this.getRandomRoomId();
      __obj.xml.attributes.rid = _loc4_;
      this.updateLiftBtn(__obj.i, __obj.xml);
      var _loc3_ = this.user_cls.getStats("keystone", {id: __obj.xml.attributes.id});
      if(_loc3_ != null)
      {
         this.user_cls.updateStats("keystone", {id: __obj.xml.attributes.id, cnt: _loc3_.attributes.cnt, used: parseInt(_loc3_.attributes.used) + 1});
      }
      _loc3_ = this.user_cls.getStats("activitie", {id: _loc4_});
      if(_loc3_ == null)
      {
         this.user_cls.addStats("activitie", {id: _loc4_, cnt: 1, used: 0});
      }
      else
      {
         this.user_cls.updateStats("activitie", {id: _loc4_, cnt: parseInt(_loc3_.attributes.cnt) + 1, used: _loc3_.attributes.used});
      }
      this.startLift(_loc4_, null, __obj);
   }
   function startLift(__id, __frame, __obj) /*: 14 4 7 13 */
   {
      if(this.room_obj.id == "lobby" && __id == "lobby")
      {
         this.onDoorBtnClick();
         return;
      }
      var _loc3_ = this.user_cls._DataMng.getSSRoomData(__id);
      _loc3_.ks_xml = __obj.xml;
      if(_loc3_.time != null && _loc3_.time > 0)
      {
         _loc6_ = _loc3_.ks_xml.attributes.time == null || _loc3_.ks_xml.attributes.time == "" ? 0 : _loc3_.ks_xml.attributes.time;
         _loc9_ = this.getCurrDate();
         _loc8_ = _loc3_.time;
         if(_loc9_ - _loc6_ < _loc8_)
         {
            this.root_mc.popupMng_mc.openPopup("small", this.message_cls.getMsgById("ss_room_" + __id + "_timeout"), 15);
            return;
         }
      }
      this.room_obj = _loc3_;
      this.root_mc.popupMng_mc.openBlock();
      if(this.room_obj == null && __id == "lobby")
      {
         this.room_obj = {id: "lobby"};
      }
      if(__frame == null)
      {
         __frame = this.lift_mc._currentframe == 1 ? "leave" : random(2) == 0 ? "up" : "down";
      }
      if(__id != "lobby")
      {
         _loc5_ = this.user_cls.getStats("activitie", {id: __id});
         if(_loc5_ != null)
         {
            this.user_cls.updateStats("activitie", {id: __id, used: parseInt(_loc5_.attributes.used) + 1, cnt: _loc5_.attributes.cnt});
         }
      }
      this.lift_mc.gotoAndPlay(__frame);
      _global.setTimeout(this.liftGo_snd, "playSound", 300, 1);
   }
   function showFloorName(Void)
   {
      this.showMessage(this.lift_mc.info_txt, "ss_room_" + this.room_obj.id);
      this.liftGo_snd.stopSound();
      this.liftOpen_snd.playSound(1);
   }
   function onArrivedFloor(Void)
   {
      this.root_mc.popupMng_mc.closeBlock();
      this.showMessage(this.lift_mc.info_txt, "ss_room_" + this.room_obj.id);
      this.lift_mc.door_btn.addHint(this.message_cls.getMsgById("ss_room_" + this.room_obj.id));
      if(!this._parent.loading_mc._visible)
      {
         this.onDoorBtnClick();
      }
   }
   function getRandomRoomId(Void)
   {
      var _loc2_ = 0;
      var _loc3_ = "";
      var _loc7_ = this.user_cls.getArtefact("keystone");
      var _loc4_ = new Array();
      var _loc8_ = new Array();
      var _loc6_ = this.user_cls._DataMng.getSSRoomsAll();
      var _loc10_ = this.getArrayByVariable(_loc6_, "type", "1");
      for(_loc2_ = 0; _loc2_ < _loc7_.length; _loc2_++)
      {
         _loc3_ = _loc7_[_loc2_].attributes.rid;
         if(_loc3_ == null || _loc3_ == "")
         {
         }
         else
         {
            _loc4_.push(_loc3_);
         }
      }
      CLogger.trace("useKeystone_arr = " + _loc4_.length);
      CLogger.trace("getSSRoomsCnt() = " + this.user_cls._DataMng.getSSRoomsCnt());
      if(_loc4_.length == 0)
      {
         return _loc10_[random(_loc10_.length)];
      }
      else if(_loc4_.length >= this.user_cls._DataMng.getSSRoomsCnt())
      {
         return _loc4_[random(_loc4_.length)];
      }
      for(var _loc9_ in _loc6_)
      {
         _loc3_ = _loc6_[_loc9_].id;
         for(_loc2_ = 0; _loc2_ < _loc4_.length; _loc2_++)
         {
            _loc5_ = _loc4_[_loc2_];
            if(_loc3_ == _loc5_)
            {
               _loc3_ = null;
               break;
            }
         }
         if(_loc3_ != null)
         {
            _loc8_.push(_loc3_);
         }
      }
      return _loc8_[random(_loc8_.length)];
   }
   function getArrayByVariable(__arr, __variable, __type) /*: 7 1 5 4 */
   {
      var _loc3_ = new Array();
      for(var _loc6_ in __arr)
      {
         _loc2_ = __arr[_loc6_][__variable];
         if(__type == _loc2_)
         {
            _loc3_.push(__arr[_loc6_].id);
         }
      }
      return _loc3_;
   }
   function showMessage(__txt, __msgId, __str)
   {
      __txt.setTextFormat(this.msg_fmt);
      __txt.setNewTextFormat(this.msg_fmt);
      __txt.embedFonts = true;
      __txt._y = this.msg_crd.y;
      if(__str == null)
      {
         __str = this.message_cls.getMsgById(__msgId);
      }
      __txt.text = __str.toUpperCase();
      var _loc4_ = __txt.getTextFormat();
      for(var _loc3_ = _loc4_.size; _loc3_ >= 8; _loc3_--)
      {
         if(__txt.textWidth > __txt.width - 8)
         {
            _loc4_.size--;
            __txt.setTextFormat(_loc4_);
         }
         else
         {
            break;
         }
      }
      __txt._y += (__txt.height - 2 - __txt.textHeight) / 2;
   }
   function leaveRoom(Void)
   {
      this.init_obj.liftDis_mc[this.init_obj.fun]();
      this.root_mc.screenMng_mc.closeScreen(this.screen_mc);
   }
   function onCloseScreen(Void)
   {
      _global.setTimeout(this.root_mc.QuestMng, "checkEvents", 35, "enter");
   }
   function updateBittyByte(Void)
   {
      this.initPanelBtn();
   }
   function setFamiliar(Void)
   {
      this.initPanelBtn();
   }
   function getCurrDate(Void)
   {
      return Math.round(new Date().getTime() / 1000 / 60);
   }
}
