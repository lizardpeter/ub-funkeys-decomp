class controls.popup.distractions.leaderboard.CLeaderBoardPopUp extends CSmartPopup
{
   var ArkOne;
   var GalaxyPlugin;
   var _DataMng;
   var _MsgMng;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var attachMovie;
   var bmFY_num;
   var bm_arr;
   var bm_fmt;
   var createClassObject;
   var curBm_num;
   var disPopup_mc;
   var failureTimeout_num;
   var init_obj;
   var moveTime_num;
   var move_bln;
   var noReg_bln;
   var scL_obj;
   var scR_obj;
   var wait_mc;
   function CLeaderBoardPopUp()
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.noReg_bln = false;
      this.init_obj = this._mcPopup.oParams;
      this.bm_arr = new Array({id:1,lbs:[{name:"sGame_lb",cr:"gameCell_mc",rh:65,x:150,y:195,w:495,h:255}],dp:null},{id:1,lbs:[{name:"mGame_lb",cr:"gameCell_mc",rh:65,x:150,y:195,w:495,h:255}],dp:null},{id:2,lbs:[{name:"pItem_lb",cr:"itemCell_mc",rh:53,x:150,y:195,w:495,h:270}],dp:null});
      this.curBm_num = 0;
      this.bm_fmt = this._mcSmartPopup.bm_txt.getTextFormat();
      this.bm_fmt.font = "DefFont_b";
      this.bmFY_num = this._mcSmartPopup.bm_txt._y;
      this._mcPopup.type = "leader_board";
      this.ArkOne = this._mcRoot.ArkOne;
      this.createProfilePlugin();
      this.initEvent();
      if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")) && this._mcRoot.ArkOne != null && this._mcRoot.ArkOne.getUser().guest == "0" && this._mcRoot.ArkOne.getUser().logged)
      {
         this.onBookmarkSelect();
      }
      else
      {
         this.createConnection();
      }
      this.openWait();
      this._mcPopup._visible = true;
   }
   function initEvent(Void)
   {
      this._mcSmartPopup.bmL_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBookmark,-1);
      this._mcSmartPopup.bmR_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBookmark,1);
      this._mcSmartPopup.scLT_btn.onPress = utils.delegate.DelegateX.create(this,this.pressOnScrollBtn,[-1,"scL_obj"]);
      this._mcSmartPopup.scLB_btn.onPress = utils.delegate.DelegateX.create(this,this.pressOnScrollBtn,[1,"scL_obj"]);
      this._mcSmartPopup.scRT_btn.onPress = utils.delegate.DelegateX.create(this,this.pressOnScrollBtn,[-1,"scR_obj"]);
      this._mcSmartPopup.scRB_btn.onPress = utils.delegate.DelegateX.create(this,this.pressOnScrollBtn,[1,"scR_obj"]);
      this._mcSmartPopup.scLT_btn.onRelease = this._mcSmartPopup.scLB_btn.onRelease = this._mcSmartPopup.scRT_btn.onRelease = this._mcSmartPopup.scRB_btn.onRelease = this._mcSmartPopup.scLT_btn.onReleaseOutside = this._mcSmartPopup.scLB_btn.onReleaseOutside = this._mcSmartPopup.scRT_btn.onReleaseOutside = this._mcSmartPopup.scRB_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.releaseOnScrollBtn);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this.GalaxyPlugin.onConnectService = utils.delegate.DelegateX.create(this,this.onConnectProfilePlugin);
      this.GalaxyPlugin.onReceiveLeaderboardStatistics = utils.delegate.DelegateX.create(this,this.onReceiveLeaderboardStatistics);
   }
   function createProfilePlugin(Void)
   {
      this.GalaxyPlugin = new Arkone.Plugins.CGalaxyPlugin(this.ArkOne,"h",String(utils.storages.CStaticStorage.getData("ARKONE_GALAXYPLUGINID")),"0",true);
      this.ArkOne.addPlugin(this.GalaxyPlugin);
      this.GalaxyPlugin.setPingTimeout(0);
   }
   function createConnection(Void)
   {
      this.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onGuestConnect);
      var _loc3_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
      this.failureTimeout_num = _global.setTimeout(this,"onFailedRequest",_loc3_ * 1000);
      this._mcRoot.connectArkone(new Object({guest:1}));
      this.noReg_bln = true;
   }
   function destroyProfilePlugin(Void)
   {
      if(this.GalaxyPlugin != null)
      {
         this.ArkOne.removePlugin(this.GalaxyPlugin);
         delete this.GalaxyPlugin;
         this.GalaxyPlugin = null;
      }
   }
   function onGuestConnect(Void)
   {
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      this.onBookmarkSelect();
   }
   function onBookmarkSelect(Void)
   {
      this.move_bln = false;
      this.setMessage(this._mcSmartPopup.bm_txt,this._MsgMng.getMsgById("popup_lb_b_" + this.curBm_num));
      var _loc5_ = this.bm_arr[this.curBm_num];
      var _loc4_ = _loc5_.lbs;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         this.addList(_loc4_[_loc3_],_loc3_);
         _loc3_ = _loc3_ + 1;
      }
      if(_loc5_.dp != null)
      {
         this[_loc4_[0].name].dataProvider = _loc5_.dp;
         return undefined;
      }
      this.openWait();
      var _loc6_ = utils.storages.CStaticStorage.getData("GETLEADERBOARD_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("GETLEADERBOARD_TIMEOUT")) : 15;
      this.failureTimeout_num = _global.setTimeout(this,"onFailedRequest",_loc6_ * 1000);
      this.GalaxyPlugin.sendGetLeaderboardStatisticRequest(_loc5_.id);
   }
   function addList(__obj, __i)
   {
      var _loc2_ = this.createClassObject(mx.controls.List,__obj.name,10 + __i,{_x:__obj.x,_y:__obj.y});
      if(__obj.cr != null)
      {
         _loc2_.cellRenderer = __obj.cr;
      }
      if(__obj.rh != null)
      {
         _loc2_.rowHeight = __obj.rh;
      }
      _loc2_.setSize(__obj.w,__obj.h);
      _loc2_.hScrollPolicy = "off";
      _loc2_.vScrollPolicy = "off";
      _loc2_.border_mc._visible = false;
      _loc2_.tabEnabled = false;
      _loc2_.setStyle("color",13727904);
      this.scL_obj = this.scR_obj = _loc2_;
   }
   function onReceiveLeaderboardStatistics(doc)
   {
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      this.wait_mc.removeMovieClip();
      var _loc3_ = new Array();
      switch(parseInt(doc.attributes.id))
      {
         case 1:
            _loc3_ = this.createGameDP(doc.firstChild);
            break;
         case 2:
            _loc3_ = this.createItemsDP(doc.firstChild);
            break;
         case 3:
            _loc3_ = this.createTimeUBDP(doc.firstChild);
      }
      var _loc5_ = this.bm_arr[this.curBm_num];
      this[_loc5_.lbs[0].name].dataProvider = _loc3_;
   }
   function processComplete(__type)
   {
      if(this.disPopup_mc != null)
      {
         return undefined;
      }
      var _loc2_ = this._MsgMng.getMsgById("popup_lb_" + __type);
      if(__type == null || _loc2_ == "")
      {
         this.closePopup();
      }
      this.disPopup_mc = this._mcPopupMng.openPopup("small",_loc2_,15,this,"closePopup",null,"closePopup");
   }
   function onReceiveGalaxyError(doc)
   {
      var _loc2_ = doc.attributes.r;
      this.processComplete("e_dc");
   }
   function onConnectProfilePlugin(__bln)
   {
      if(!__bln)
      {
         this.processComplete("e_dc");
      }
   }
   function onFailedRequest(Void)
   {
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      this.processComplete("e_sd");
   }
   function createGameDP(__xml)
   {
      var _loc4_ = __xml.childNodes;
      var _loc11_ = new Array();
      var _loc10_ = new Array();
      var _loc9_ = new Array();
      var _loc2_ = 0;
      var _loc6_;
      var _loc5_;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc6_ = _loc4_[_loc2_].attributes.id;
         _loc5_ = this._MsgMng.getMsgById("game_" + String(_loc4_[_loc2_].attributes.id));
         _loc3_ = this._DataMng.getTrophyData(String(parseInt(_loc6_) - 1)).url;
         if(_loc3_ == "" || _loc3_ == null)
         {
            _loc3_ = "coin_img.png";
         }
         _loc10_.addItem({id:_loc6_,url:_loc3_,name:_loc5_,cnt:parseInt(_loc4_[_loc2_].attributes.sp)});
         if(this._DataMng.getGameData(_loc6_).mp == "1")
         {
            _loc9_.addItem({id:_loc6_,url:_loc3_,name:_loc5_,cnt:parseInt(_loc4_[_loc2_].attributes.mp)});
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc10_.sortOn("cnt",Array.DESCENDING | Array.NUMERIC);
      _loc9_.sortOn("cnt",Array.DESCENDING | Array.NUMERIC);
      this.bm_arr[0].dp = _loc10_;
      this.bm_arr[1].dp = _loc9_;
      if(this.curBm_num == 1)
      {
         return _loc9_;
      }
      return _loc10_;
   }
   function createItemsDP(__xml)
   {
      var _loc3_ = __xml.childNodes;
      var _loc8_ = new Array();
      var _loc7_ = new Array();
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_].attributes.id;
         _loc7_.addItem({id:_loc4_,cnt:parseInt(_loc3_[_loc2_].attributes.c),data:this._DataMng.getItemData(_loc4_)});
         _loc2_ = _loc2_ + 1;
      }
      _loc7_.sortOn("cnt",Array.DESCENDING | Array.NUMERIC);
      this.bm_arr[this.curBm_num].dp = _loc7_;
      return _loc7_;
   }
   function createTimeUBDP(__xml)
   {
      return undefined;
   }
   function clickOnBookmark(__num)
   {
      this.removeLists();
      var _loc2_ = this.curBm_num + __num;
      if(_loc2_ < 0 && __num == -1)
      {
         _loc2_ = this.bm_arr.length - 1;
      }
      else if(_loc2_ == this.bm_arr.length && __num == 1)
      {
         _loc2_ = 0;
      }
      this.curBm_num = _loc2_;
      this.onBookmarkSelect();
   }
   function pressOnScrollBtn(__arr)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveMenu(__arr[0],this[__arr[1]]);
   }
   function releaseOnScrollBtn(Void)
   {
      this._mcRoot.cteateTempFocus();
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
   function moveMenu(__num, __lb)
   {
      if(!this.move_bln)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         return undefined;
      }
      __lb.vPosition += __num;
      this.moveTime_num = _global.setTimeout(this,"moveMenu",200,__num,__lb);
   }
   function clickOnClose(Void)
   {
      this.closePopup();
   }
   function closePopup(Void)
   {
      if(this.noReg_bln)
      {
         this.GalaxyPlugin.onConnectService = null;
         this.ArkOne.disconnect();
      }
      this.destroyProfilePlugin();
      this.init_obj.owner[this.init_obj.fun]();
      super.closePopup();
   }
   function openWait(Void)
   {
      if(this.wait_mc != null)
      {
         return undefined;
      }
      this.attachMovie("wait_mc","wait_mc",1000);
      var _loc2_ = this.wait_mc.mes_txt;
      this.setDefaultFont(_loc2_);
      _loc2_.text = this._MsgMng.getMsgById("label_wait");
      this.setCenterHeight(_loc2_);
   }
   function setMessage(__txt, __str)
   {
      __txt.setTextFormat(this.bm_fmt);
      __txt.setNewTextFormat(this.bm_fmt);
      __txt._y = this.bmFY_num;
      this.setDefaultFont(__txt);
      __txt.text = __str.toUpperCase();
      var _loc3_ = __txt.getTextFormat();
      var _loc4_ = _loc3_.size;
      while(_loc4_ >= 8)
      {
         if(__txt.textWidth <= __txt._width - 4)
         {
            break;
         }
         _loc3_.size--;
         __txt.setTextFormat(_loc3_);
         __txt.setNewTextFormat(_loc3_);
         _loc4_ = _loc4_ - 1;
      }
      this.setCenterHeight(__txt);
   }
   function setCenterHeight(__txt)
   {
      var _loc3_ = __txt._y;
      var _loc4_ = __txt._height;
      var _loc2_ = __txt.textHeight;
      __txt._y = _loc3_ + (_loc4_ - _loc2_) / 2;
   }
   function removeLists(Void)
   {
      var _loc3_ = this.bm_arr[this.curBm_num].lbs;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this[_loc3_[_loc2_].name].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
   }
}
