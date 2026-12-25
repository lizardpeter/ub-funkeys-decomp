class controls.popup.ugg.CUGGPopUp extends CSmartPopup
{
   function CUGGPopUp()
   {
      super();
      this._mcPopup.type = "ug_game";
      this.commUgg_cls = this._mcRoot.Comm.commUgg_cls;
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._oParams = this._mcPopup.oParams;
      this._mcRoot.Comm.loadData(this._User.sName, "uglevels", this._oParams.room.name);
      this._mcSmartPopup.startContainer_mc.createEmptyMovieClip("bg_mc", 1).loadMovie(utils.storages.CStaticStorage.getData("PATH_GAME").toString() + this._oParams.room.prev);
      this.gamePrev_arr = new Array();
      this.boommark_arr = new Array("top_mc", "lts_mc", "rnd_mc", "srch_mc");
      this._aBtnLabels.newGame_btn = this._MsgMng.getMsgById("label_ugg_new_game");
      this._aBtnLabels.newGame_btn_l = this._MsgMng.getMsgById("label_ugg_m_fng");
      this._aBtnLabels.workshop_btn = this._MsgMng.getMsgById("label_ugg_workshop");
      this._aBtnLabels.workshop_btn_l = this._MsgMng.getMsgById("label_ugg_m_ws");
      this._aBtnLabels.playGames_btn = this._MsgMng.getMsgById("label_ugg_play_games");
      this._aBtnLabels.playGames_btn_l = this._MsgMng.getMsgById("label_ugg_m_pg");
      this._aBtnLabels.play_btn = this._MsgMng.getMsgById("label_ugg_play");
      this._aBtnLabels.edit_btn = this._MsgMng.getMsgById("label_ugg_edit");
      this._aBtnLabels.caf_btn = this._MsgMng.getMsgById("label_ugg_caf");
      this._aBtnLabels.share_btn = this._MsgMng.getMsgById("label_ugg_shr");
      this._aBtnLabels.del_btn = this._MsgMng.getMsgById("label_ugg_del");
      this._aBtnLabels.top_btn = this._MsgMng.getMsgById("label_ugg_top");
      this._aBtnLabels.lts_btn = this._MsgMng.getMsgById("label_ugg_lts");
      this._aBtnLabels.rnd_btn = this._MsgMng.getMsgById("label_ugg_rnd");
      this._aBtnLabels.rndm_btn = this._MsgMng.getMsgById("label_ugg_rndm");
      this._aBtnLabels.srch_btn = this._MsgMng.getMsgById("label_ugg_srch");
      this._aBtnLabels.back_btn = this._MsgMng.getMsgById("label_back");
      this._aBtnLabels.go_btn = this._MsgMng.getMsgById("label_go");
      this._aBtnLabels.prev_btn = this._MsgMng.getMsgById("label_ugg_prev");
      this._aBtnLabels.next_btn = this._MsgMng.getMsgById("label_ugg_next");
      this.commBtn_arr = new Array("playGames_btn", "cash_btn", "share_btn", "caf_btn");
      this.newGame_btn = false;
   }
   function setData(__xml) /*: 7 6 */
   {
      this.data_xml = __xml;
      if(this.isAgoraEnabled())
      {
         this.commUgg_cls.getSharedLevels(this._oParams.room.name, {owner: this, fun: this.onGetSharedLevels, arg: [], funE: this.onGetSharedLevels});
      }
      else
      {
         this.onGetSharedLevels();
      }
   }
   function showPopUp(Void)
   {
      this._mcSmartPopup.play();
   }
   function initMusic(Void)
   {
      this.attachMovie("music_mc", "music_mc", 200);
      var _loc2_ = this._DataMng.getMusicData(this._mcPopup.type);
      if(_loc2_ != null)
      {
         this.music_mc.init(_loc2_.url);
      }
   }
   function playBgMusic(__bln)
   {
      if(__bln)
      {
         this.music_mc.startMusic();
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function onGetSharedLevels(__xml)
   {
      CLogger.trace("onGetSharedLevels:: len = " + __xml.childNodes.length);
      if(__xml.childNodes.length == null || __xml.childNodes.length == 0)
      {
         this.showPopUp();
         return;
      }
      this.save_arr = new Array();
      this.update_arr = new Array();
      var _loc12_ = this.getLevelsByType("s");
      var _loc13_ = _loc12_.length;
      for(var _loc7_ = _loc13_; _loc7_ >= 0; _loc7_--)
      {
         _loc4_ = _loc12_[_loc7_];
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_, "id", "0");
         _loc11_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_, "sh", "0");
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_, "ver", "0");
         _loc10_ = __xml.childNodes.length;
         _loc6_ = false;
         for(_loc3_ = _loc10_; _loc3_ >= 0; _loc3_--)
         {
            _loc2_ = __xml.childNodes[_loc3_];
            if(_loc9_ == _loc2_.attributes.id)
            {
               _loc6_ = true;
               if(_loc8_ == utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "ver", "0"))
               {
                  if(_loc11_ == "0")
                  {
                     this.save_arr.push(_loc4_);
                  }
               }
               else
               {
                  this.update_arr.push(_loc2_);
                  _loc4_.removeNode();
               }
               _loc2_.removeNode();
               break;
            }
         }
         if(!_loc6_)
         {
            this.onDelLevel(_loc4_);
         }
      }
      for(_loc7_ = 0; _loc7_ < __xml.childNodes.length; _loc7_++)
      {
         this.update_arr.push(__xml.childNodes[_loc7_]);
      }
      this.checkSaveLevel();
   }
   function checkSaveLevel(__id, __ver) /*: 13 3 8 */
   {
      if(__id != null && __ver != null)
      {
         _loc2_ = this.getLevelById();
         if(_loc2_ != null)
         {
            _loc2_.attributes.id = __id;
            _loc2_.attributes.ver = __ver;
            _loc2_.attributes.sh = __id != null ? "1" : "0";
         }
      }
      if(this.save_arr.length > 0)
      {
         _loc2_ = <XMLNode>(this.save_arr.pop());
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "");
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", "");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
         _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc2_, "level_data", true);
         this.commUgg_cls.saveLevel(this._oParams.room.name, _loc7_, _loc5_, _loc4_, _loc6_, {owner: this, fun: this.checkSaveLevel, funE: this.checkSaveLevel, arg: []});
      }
      else
      {
         this.checkEndUpdate();
      }
   }
   function checkEndUpdate(Void) /*: 8 0 */
   {
      CLogger.trace("checkEndUpdate = " + this.update_arr.length);
      if(this.update_arr.length > 0)
      {
         _loc2_ = <XMLNode>(this.update_arr.pop());
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "0");
         this.commUgg_cls.getLevel(_loc3_, {owner: this, fun: this.onGetLevel, funE: this.checkEndUpdate, arg: [_loc3_, null, _loc2_]});
      }
      else
      {
         this._mcRoot.Comm.saveData(this._User.sName, "uglevels", this.data_xml, this._oParams.room.name);
         this.showPopUp();
      }
   }
   function getFreeSlot(Void)
   {
      var _loc2_ = null;
      for(var _loc4_ = 0; _loc4_ < this.data_xml.childNodes.length; _loc4_++)
      {
         if(utils.xml.CXMLUtils.getAttributeAsString(this.data_xml.childNodes[_loc4_], "n", "") == "")
         {
            _loc2_ = this.data_xml.childNodes[_loc4_];
            break;
         }
      }
      return {xml: _loc2_, i: _loc4_};
   }
   function getLevelById(__id)
   {
      for(var _loc2_ = 0; _loc2_ < this.data_xml.childNodes.length; _loc2_++)
      {
         _loc3_ = this.data_xml.childNodes[_loc2_];
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "id", "0");
         if(_loc4_ == __id)
         {
            return _loc3_;
         }
      }
      return _loc3_;
   }
   function getLevelsByType(__type)
   {
      var _loc7_ = new Array();
      for(var _loc3_ = 0; _loc3_ < this.data_xml.childNodes.length; _loc3_++)
      {
         _loc2_ = this.data_xml.childNodes[_loc3_];
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "0");
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
         if(_loc4_ != "0" && __type == "s" || _loc4_ == "0" && _loc5_ != "" && __type == "l")
         {
            _loc7_.push(_loc2_);
         }
      }
      return _loc7_;
   }
   function checkLevelSlots(Void) /*: 11 0 */
   {
      var _loc5_ = this.getLevelsByType("l");
      var _loc4_ = this.data_xml.childNodes.length;
      for(var _loc2_ = _loc4_; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.data_xml.childNodes[_loc2_];
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "n", "") == "")
         {
            _loc3_.removeNode();
         }
      }
      if(_loc5_.length < 10)
      {
         this.data_xml.appendChild(new XML("<level n=\"\"><level_data /></level>").firstChild);
      }
      this.initGameSlots(this._mcSmartPopup, this.data_xml.childNodes, {x: 50, y: 80, s: 6}, {r: 10, c: 2});
   }
   function saveData(Void)
   {
      this._mcRoot.Comm.saveData(this._User.sName, "uglevels", this.data_xml, this._oParams.room.name);
      this.updateScreen();
   }
   function initStart(Void)
   {
      this.select_num = null;
      if(!this._mcPopup._visible)
      {
         this.initMusic();
         this._mcPopupMng.setAnimationActiveTopScreen(false);
         this._oParams.owner.owner_mc.bitty_mc.removeJammer();
      }
      this._mcPopup._visible = true;
      this.setMessage("msg_txt", this._MsgMng.getMsgById("game_" + this._oParams.room.id));
      this.setMessage("playG_txt", this._aBtnLabels.playGames_btn);
      this.setBtnEnabled();
   }
   function initWorkShop(Void)
   {
      this.initScroll();
      if(this.select_num == null)
      {
         this.checkLevelSlots();
      }
      this.setMessage("msg_txt", this._MsgMng.getMsgById("game_" + this._oParams.room.id));
      this.setMessage("screen_txt", this._MsgMng.getMsgById("label_ugg_ws"), "DefFont_i");
      this.setMessage("share_txt", this._aBtnLabels.share_btn);
      this.setMessage("caf_txt", this._aBtnLabels.caf_btn);
      this.setMessage("del_txt", this._aBtnLabels.del_btn);
      this.setBtnEnabled();
   }
   function initPlayGame(Void)
   {
      this.setMessage("msg_txt", this._MsgMng.getMsgById("game_" + this._oParams.room.id));
      this.setMessage("bm_txt", "");
      this.clickOnBM(0);
   }
   function initGameSlots(__mc, __arr, __crd, __cnt) /*: 11 10 9 7 8 */
   {
      this.gamePrev_arr.splice(0);
      var _loc5_ = -1;
      this.gamePrev_mc.removeMovieClip();
      this.gamePrevMask_mc.removeMovieClip();
      this.gamePrev_mc = __mc.createEmptyMovieClip("gameContainer_mc", 10);
      this.gamePrevMask_mc = __mc.attachMovie("gamePrevMask_mc", "gamePrevMask_mc", 11);
      this.gamePrev_mc._x = this.gamePrevMask_mc._x = __crd.x;
      this.gamePrev_mc._y = this.gamePrevMask_mc._y = __crd.y;
      for(var _loc6_ = 0; _loc6_ < __cnt.r; _loc6_++)
      {
         for(_loc3_ = 0; _loc3_ < __cnt.c; _loc3_++)
         {
            _loc4_ = __arr[++_loc5_];
            if(_loc4_ == null)
            {
               break;
            }
            _loc2_ = this.gamePrev_mc.attachMovie("tn_mc", "tn_" + _loc5_.toString() + "_mc", _loc5_);
            _loc2_._x = _loc3_ * (_loc2_._width + __crd.s);
            _loc2_._y = _loc6_ * (_loc2_._height + __crd.s);
            _loc2_.init(_loc4_, this, "ws").onRelease = utils.delegate.DelegateX.create(this, this.onSelectClick, _loc2_);
            this.gamePrev_arr.push(_loc2_);
         }
         if(_loc4_ == null)
         {
            break;
         }
      }
      this.gamePrev_mc.setMask(this.gamePrevMask_mc);
      this.showScroll();
   }
   function removeGameSlots(Void)
   {
      this.clearSelection();
      this.gamePrev_mc.removeMovieClip();
      this.gamePrevMask_mc.removeMovieClip();
   }
   function onSelectClick(__mc)
   {
      var _loc4_ = this.gamePrev_arr.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(this.gamePrev_arr[_loc2_] == __mc)
         {
            _loc3_ = this.select_num;
            this.gamePrev_arr[_loc2_].select(true);
            this.select_num = _loc2_;
            if(_loc3_ != _loc2_)
            {
               this.updateImgPrev();
            }
         }
         else
         {
            this.gamePrev_arr[_loc2_].select(false);
         }
      }
   }
   function clickOnBack(Void)
   {
      this.removeGameSlots(this._mcSmartPopup);
      this._mcSmartPopup.gotoAndStop("start");
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnCreateNewGame(Void)
   {
      var _loc3_ = this.getFreeSlot();
      if(_loc3_.xml == null)
      {
         this._mcPopupMng.openPopup("small", this._MsgMng.getMsgById("popup_ugg_noslot"), 5);
      }
      else
      {
         this.newGame_btn = true;
         this.select_num = _loc3_.i;
         this.scenarios_fun = this.clickOnBack;
         _global.setTimeout(this._mcSmartPopup, "gotoAndStop", 5000, "workshop");
         this.openGame(_loc3_.xml, "1");
      }
   }
   function clickOnMyWorkshop(Void)
   {
      this._mcSmartPopup.gotoAndStop("workshop");
   }
   function clickOnPlayGames(Void)
   {
      this._mcSmartPopup.gotoAndStop("games");
   }
   function clickOnGetCoins(Void) /*: 5 0 */
   {
      this.commUgg_cls.getCoins(this._oParams.room.name, {owner: this, fun: this.onGetCoins, arg: []});
   }
   function clickOnPlayGame(Void)
   {
      var _loc2_ = this.checkGameName();
      if(_loc2_ == null)
      {
         return;
      }
      this.openGame(_loc2_, "0");
   }
   function clickOnEditGame(Void)
   {
      var _loc2_ = this.checkGameData();
      if(_loc2_ == null)
      {
         return;
      }
      this.newGame_btn = _loc2_.firstChild.firstChild == null;
      this.openGame(_loc2_, "1");
   }
   function clickOnChallFriends(Void) /*: 9 0 */
   {
      var _loc2_ = this.checkGameName();
      if(_loc2_ == null)
      {
         return;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "");
      if(_loc3_ == "")
      {
         this._mcPopupMng.openPopup("small", this._MsgMng.getMsgById("popup_ugg_noshare"), 5);
         return;
      }
      this._mcPopupMng.openSmartPopup("challenge_friend", {data_xml: _loc2_, yesEvent: {owner: this, method: "onChallengeFriend", arg: []}});
   }
   function clickOnShareGame(__type) /*: 19 18 */
   {
      var _loc2_ = this.checkGameName();
      if(_loc2_ == null)
      {
         return;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "0");
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "ver", "1");
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", "");
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
      var _loc13_ = utils.xml.CXMLUtils.findChildByName(_loc2_, "level_data", true);
      if(__type == null && _loc3_ == "0")
      {
         this._mcPopupMng.openSmartPopup("ugg_question", {url_str: _loc4_, name_str: _loc5_, mes_str: this._MsgMng.getMsgById("popup_ugg_share"), obj: this, funYes: "clickOnShareGame", argYes: "s"});
         return;
      }
      if(_loc3_ == "0")
      {
         this.commUgg_cls.addLevel(this._oParams.room.name, _loc5_, {owner: this, fun: this.onAddLevel, funE: this.chageName, arg: []});
      }
      else
      {
         this.commUgg_cls.getLevelInfo(_loc3_, this._oParams.room.name, {owner: this, fun: this.onGetLevelInfo, arg: [{xml: _loc2_}, {xml: null}]}, true);
      }
   }
   function clickOnDeleteGame(__type) /*: 14 13 */
   {
      var _loc2_ = this.checkGameName();
      if(_loc2_ == null)
      {
         return;
      }
      if(__type == null)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", "");
         _loc11_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
         this._mcPopupMng.openSmartPopup("ugg_question", {url_str: _loc5_, name_str: _loc11_, mes_str: this._MsgMng.getMsgById("popup_ugg_delete"), obj: this, funYes: "clickOnDeleteGame", argYes: "d"});
         return;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "0");
      if(_loc3_ == "0")
      {
         this.onDelLevel();
      }
      else
      {
         this.commUgg_cls.delLevel(_loc3_, {owner: this, fun: this.onDelLevel, arg: []});
      }
   }
   function clickOnBM(__num)
   {
      for(var _loc3_ in this.boommark_arr)
      {
         this._mcSmartPopup.games_mc[this.boommark_arr[_loc3_]].showBookmark(_loc3_ == __num);
      }
   }
   function openGame(__xml, __type)
   {
      this._oParams.ugid = utils.xml.CXMLUtils.getAttributeAsString(__xml, "id", "-1");
      this._oParams.ugmode = __type;
      this._oParams.data_xml = __xml;
      this._oParams.uggpopup_mc = this;
      this._oParams.name_arr = this.getNameArr();
      this._mcScreenMng.openNewScreen("game", this._oParams);
   }
   function updateScreen(Void)
   {
      this.gamePrev_arr[this.select_num].updateData("s");
      this.updateImgPrev();
   }
   function clearSelection(Void)
   {
      this.select_num = null;
      this.updateImgPrev();
   }
   function updateImgPrev(Void)
   {
      var _loc2_ = this._mcSmartPopup.imgPrev_mc.container_mc;
      _loc2_.prev_mc.removeMovieClip();
      var _loc3_ = this.gamePrev_arr[this.select_num].data_xml;
      _loc2_.createEmptyMovieClip("prev_mc", 1).loadMovie(utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "tnurl", ""));
      this.setMessage("pamePrev_txt", utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "n", ""), "DefFont_i");
      this.setBtnEnabled();
   }
   function setMessage(__txt, __str, __stl) /*: 6 4 5 3 */
   {
      var _loc2_ = this._mcSmartPopup[__txt];
      this.setDefaultFont(_loc2_, __stl);
      _loc2_.text = __str.toUpperCase();
   }
   function setMessageByTf(__txt, __str)
   {
      this.setDefaultFont(__txt);
      __txt.text = __str.toUpperCase();
   }
   function chageName(Void)
   {
      var _loc2_ = this.checkGameName();
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", "");
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
      this._mcPopupMng.openSmartPopup("ugg_name_change", {url_str: _loc4_, name_str: _loc7_, mes_str: this._MsgMng.getMsgById("popup_ugg_ch_name"), obj: this, funYes: "onChangeName"});
   }
   function onChangeName(__name) /*: 8 3 */
   {
      var _loc2_ = this.checkGameData();
      _loc2_.attributes.n = __name;
      this.saveData();
      this.commUgg_cls.addLevel(this._oParams.room.name, __name, {owner: this, fun: this.onAddLevel, funE: this.chageName, arg: []});
   }
   function onEditGame(__type) /*: 19 18 */
   {
      if(__type == null)
      {
         if(this.scenarios_fun != null)
         {
            this.runScenarios([]);
         }
         return;
      }
      var _loc8_ = this.gamePrev_arr[this.select_num].data_xml;
      if(utils.xml.CXMLUtils.getAttributeAsString(_loc8_, "id", "0") != "0")
      {
         _loc8_.attributes.sh = "0";
         this.onAddLevel();
      }
      this.checkLevelSlots();
      this.saveData();
      if(this.newGame_btn)
      {
         _loc3_ = this._User.findGame(this._oParams.room.id);
         if(_loc3_ == null)
         {
            _loc3_ = this._User.addGame(this._oParams.room.id, "green", false);
         }
         _loc4_ = _loc3_.attributes.cnt == null ? 1 : parseInt(_loc3_.attributes.cnt) + 1;
         _loc3_.attributes.cnt = _loc4_;
         if(_loc4_ != null && _loc4_ != 0)
         {
            _loc7_ = utils.xml.CXMLUtils.findChildByName(this._oParams.room.xmlData, "points-to-gameroom", true);
            _loc5_ = utils.xml.CXMLUtils.findChildByName(this._oParams.room.xmlData, "points-to-trophy", true);
            _loc6_ = _loc5_.attributes.id;
            if(_loc4_ == _loc7_.attributes.points && _loc3_.attributes.is_free != "true")
            {
               _loc2_ = _loc7_.attributes.id;
               _loc9_ = this._mcRoot.DataMng.getItemData(_loc2_);
               this._User.addItem(_loc2_, 1);
               _loc3_.attributes.is_free = "true";
               _loc10_ = _loc2_ == "477a" || _loc2_ == "478a" || _loc2_ == "479a" || _loc2_ == "480a" ? "" : "THE";
               _loc13_ = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc9_.fill;
               _loc16_ = this._MsgMng.getMsgById("over_game_un_i", [_loc9_.name, _loc10_]);
               this._mcPopupMng.openSmartPopup("add_prize", {mes_str: _loc16_, frame: "1", url_str: _loc13_, obj: this, funYes: this.showMilestone, argYes: ["56", parseInt(_loc2_).toString()]});
            }
            if(_loc4_ == _loc5_.attributes.points && this._User.findTrophy(_loc6_) == null)
            {
               _loc11_ = this._mcRoot.DataMng.getTrophyData(_loc6_);
               this._User.addTrophy(_loc6_, _loc5_.attributes.points, this._oParams.room.id);
               _loc16_ = this._MsgMng.getMsgById("over_game_tr", [this._MsgMng.getMsgById("game_" + this._oParams.room.id)]);
               _loc13_ = String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc11_.url;
               this._mcPopupMng.openSmartPopup("add_prize", {mes_str: _loc16_, url_str: _loc13_, frame: "big"});
            }
         }
      }
   }
   function onGetCoins(__xml) /*: 5 3 */
   {
      if(__xml == null)
      {
         return;
      }
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(__xml, "c", 0);
      this._User.changeBalance(_loc2_);
      this._mcPopupMng.openSmartPopup("ugg_get_coins", {mes_str: this._MsgMng.getMsgById("popup_ugg_get_coins", [_loc2_.toString()])});
   }
   function onAddLevel(__xml) /*: 11 7 */
   {
      var _loc2_ = __xml == null ? this.gamePrev_arr[this.select_num].data_xml : __xml;
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "");
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", "");
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "");
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc2_, "level_data", true);
      this.commUgg_cls.saveLevel(this._oParams.room.name, _loc6_, _loc4_, _loc3_, _loc5_, {owner: this, fun: this.onSaveLevel, arg: []});
   }
   function onGetLevel(__id, __xml, __sxml) /*: 11 10 9 2 */
   {
      CLogger.trace("onGetLevel = " + __id);
      var _loc3_ = new XML("<level/>").firstChild;
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(__sxml, "id", "");
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(__sxml, "tnurl", "");
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(__sxml, "n", "");
      var _loc6_ = _loc5_.split(".");
      for(var _loc4_ in __sxml.attributes)
      {
         _loc3_.attributes[_loc4_] = __sxml.attributes[_loc4_];
      }
      _loc3_.attributes.sh = "1";
      _loc3_.appendChild(__xml.firstChild);
      this.data_xml.appendChild(_loc3_);
      this.checkEndUpdate();
   }
   function onGetLevelInfo(__oldObj, __obj) /*: 13 2 12 */
   {
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(__obj.xml, "ver", 1);
      var _loc10_ = utils.xml.CXMLUtils.getAttributeAsNumber(__oldObj.xml, "ver", 1);
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(__oldObj.xml, "id", "");
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__oldObj.xml, "tnurl", "");
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(__oldObj.xml, "n", "");
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(__oldObj.xml, "level_data", true);
      this.commUgg_cls.saveLevel(this._oParams.room.name, _loc6_, _loc4_, _loc3_, _loc5_, {owner: this, fun: this.onSaveLevel, arg: []});
      this.saveData();
   }
   function onSaveLevel(__id, __ver, __lcnt)
   {
      this.gamePrev_arr[this.select_num].data_xml.attributes.id = __id;
      this.gamePrev_arr[this.select_num].data_xml.attributes.ver = __ver;
      this.gamePrev_arr[this.select_num].data_xml.attributes.sh = __id != null ? "1" : "0";
      if(this._mcSmartPopup._currentframe == 12)
      {
         this.checkLevelSlots();
         this.saveData();
      }
   }
   function onChallengeFriend(__id) /*: 9 8 */
   {
      var _loc2_ = this.gamePrev_arr[this.select_num].data_xml;
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "id", "");
      this._mcRoot.UserPlugin.sendInvitation(__id, {p: "", bid: _loc3_, gid: this._oParams.room.id, av: ""});
   }
   function onDelLevel(__xml)
   {
      var _loc2_ = __xml == null ? this.gamePrev_arr[this.select_num].data_xml : __xml;
      CLogger.trace("onDelLevel  id =  " + _loc2_.attributes.id);
      this._mcRoot.Comm.delFile(utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "tnurl", ""));
      _loc2_.removeNode();
      if(this._mcSmartPopup._currentframe == 12)
      {
         this.checkLevelSlots();
         this.saveData();
      }
   }
   function getNameArr(Void)
   {
      var _loc4_ = "";
      var _loc5_ = this.data_xml.childNodes.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.data_xml.childNodes[_loc2_], "n", "");
         if(_loc3_ != "")
         {
            _loc4_ += _loc3_ + "|";
         }
      }
      return _loc4_;
   }
   function checkGameData(Void)
   {
      var _loc2_ = this.gamePrev_arr[this.select_num].data_xml;
      if(this.select_num == null || _loc2_ == null)
      {
         this._mcPopupMng.openPopup("small", this._MsgMng.getMsgById("popup_ugg_nosel"), 5);
      }
      return _loc2_;
   }
   function checkGameName(Void)
   {
      var _loc2_ = this.checkGameData();
      if(_loc2_ == null)
      {
         return;
      }
      if(utils.xml.CXMLUtils.getAttributeAsString(_loc2_, "n", "") == "")
      {
         this._mcPopupMng.openPopup("small", this._MsgMng.getMsgById("popup_ugg_nogame"), 5);
         return null;
      }
      return _loc2_;
   }
   function checkLocalName(__name)
   {
      if(__name == "" || this._mcRoot.Format.noSpacesStr(__name).length == 0)
      {
         return "popup_ugg_ch_name_empty";
      }
      for(var _loc2_ = 0; _loc2_ < this.data_xml.childNodes.length; _loc2_++)
      {
         if(this.data_xml.childNodes[_loc2_].attributes.n == __name)
         {
            return "popup_ugg_ch_name_used";
         }
      }
   }
   function getMsgById(__id, __params) /*: 4 3 2 */
   {
      return this._MsgMng.getMsgById(__id, __params);
   }
   function getTriadFormatter(__num)
   {
      return this._mcRoot.Format.triadFormatter(__num);
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      this.setDefaultFont(__txt);
      var _loc3_ = String(__btn).split(".");
      var _loc2_ = _loc3_[_loc3_.length - 1];
      if(this._aBtnLabels[_loc2_] != null)
      {
         if(__state == "l")
         {
            __txt.text = this._aBtnLabels[_loc2_ + "_" + __state];
         }
         else
         {
            __txt.text = this._aBtnLabels[_loc2_];
         }
      }
   }
   function setBtnEnabled(Void)
   {
      var _loc3_ = this.isAgoraEnabled();
      var _loc4_ = this.gamePrev_arr[this.select_num].data_xml;
      for(var _loc2_ = 0; _loc2_ < this.commBtn_arr.length; _loc2_++)
      {
         this._mcSmartPopup[this.commBtn_arr[_loc2_]]._visible = _loc3_;
      }
      this._mcSmartPopup.share_btn._visible = utils.xml.CXMLUtils.getAttributeAsString(_loc4_, "sh", "0") != "1" && _loc3_;
      this._mcSmartPopup.del_btn._visible = !(!_loc3_ && utils.xml.CXMLUtils.getAttributeAsString(_loc4_, "id", "0") != "0");
   }
   function isAgoraEnabled(Void)
   {
      return this._User.hasWebRegistration() && this._mcRoot.ArkOne != null && this._mcRoot.ArkOne.getUser().guest == "0" && this._mcRoot.ArkOne.getUser().logged;
   }
   function getParams(__param)
   {
      return this[__param];
   }
   function initScroll(Void)
   {
      this.slider_mc = this._mcSmartPopup.slider_mc;
      this.sliderBg_mc = this._mcSmartPopup.sliderBg_mc;
      this.slider_mc._visible = false;
      this.sliderBg_mc._visible = false;
      this.s_x = this.slider_mc._x;
      this.min_y = 518;
      this.max_y = 82;
      this.length = this.min_y - this.max_y;
      this.slider_mc.onPress = utils.delegate.DelegateX.create(this, this.onSliderPress);
      this.slider_mc.onRelease = utils.delegate.DelegateX.create(this, this.onSliderRelease);
      this.slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this, this.onSliderRelease);
   }
   function showScroll(Void)
   {
      this.st_y = this.gamePrev_mc._y;
      this.slider_mc._visible = this.gamePrev_mc._height > this.gamePrevMask_mc._height;
      this.sliderBg_mc._visible = this.gamePrev_mc._height > this.gamePrevMask_mc._height;
      this.slider_mc._y = this.max_y;
      if(this.select_num > 9 && this.slider_mc._visible)
      {
         this.slider_mc._y = this.min_y;
         this.onSliderMove();
      }
   }
   function onSliderPress(Void)
   {
      this.slider_mc.startDrag(false, this.s_x, this.min_y, this.s_x, this.max_y);
      this.onMouseMove = utils.delegate.DelegateX.create(this, this.onSliderMove);
   }
   function onSliderMove(Void)
   {
      var _loc3_ = (this.gamePrev_mc._height + 4 - this.gamePrevMask_mc._height) / this.length;
      var _loc2_ = (this.slider_mc._y - this.max_y) * _loc3_;
      this.gamePrev_mc._y = this.st_y - _loc2_;
   }
   function onSliderRelease(Void)
   {
      this.slider_mc.stopDrag();
      delete this.onMouseMove;
   }
   function runScenarios(__arr)
   {
      this.scenarios_fun.apply(this, __arr);
      this.scenarios_fun = null;
   }
   function showMilestone(__id, __zone) /*: 4 3 2 */
   {
      this._User.addMilestone(__id, __zone);
      this._mcPopupMng.showMilestonePopup(__id, __zone);
   }
}
