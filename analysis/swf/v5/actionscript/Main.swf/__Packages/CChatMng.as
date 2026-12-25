class CChatMng extends MovieClip
{
   var a_btn;
   var b_btn;
   var bitty_obj;
   var bl_btn;
   var bl_closed_hint;
   var bl_opened_hint;
   var buddiesList_mc;
   var categoryF_arr;
   var categoryS_arr;
   var category_arr;
   var chatBoard_mc;
   var chatMenu_arr;
   var chat_array;
   var chat_xml;
   var currentCat_num;
   var em_btn;
   var fs_btn;
   var funkeyCatNum_num;
   var group_mc;
   var help_btn;
   var menuDepths_num;
   var menuObj_arr;
   var nStatus;
   var off_btn;
   var on_btn;
   var q_btn;
   var root;
   var smileCatNum_num;
   var smileTab_mc;
   var startX_num;
   var startY_num;
   var status_txt;
   function CChatMng()
   {
      super();
   }
   function init(__xml)
   {
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.chat_array = new Array();
      this.chat_xml = __xml;
      this.chatMenu_arr = new Array();
      this.startX_num = 50;
      this.startY_num = 110;
      this.menuDepths_num = 100;
      this.funkeyCatNum_num = 3;
      this.smileCatNum_num = 4;
      this.currentCat_num = null;
      this.menuObj_arr = new Array({_x:50,_y:110,id:0,color_num:16763904},{_x:275,_y:70,id:1,color_num:16756224},{_x:500,_y:110,id:2,color_num:13625344});
      this.group_mc.swapDepths(500);
      this.initEvent();
      this.parseXML();
      this.initSmileTab();
      this.setStatus(0);
      this.initHint();
   }
   function initHint(Void)
   {
      this.help_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_h"));
      this.on_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_c0"));
      this.off_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_c1"));
      this.bl_opened_hint = this.root.MsgMng.getMsgById("btn_chat_bl_opened");
      this.bl_closed_hint = this.root.MsgMng.getMsgById("btn_chat_bl_closed");
      this.bl_btn.addHint(this.bl_opened_hint);
      this.em_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_em"));
      this.fs_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_fs"));
      this.b_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_b"));
      this.q_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_q"));
      this.a_btn.addHint(this.root.MsgMng.getMsgById("btn_chat_a"));
      this.buddiesList_mc.initHint();
      this.chatBoard_mc.initHint();
   }
   function initEvent(Void)
   {
      this.help_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnHelp);
      this.bl_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBL);
      this.on_btn.onRelease = utils.delegate.DelegateX.create(this,this.setStatus,1);
      this.off_btn.onRelease = utils.delegate.DelegateX.create(this,this.setStatus,0);
   }
   function parseXML(Void)
   {
      this.category_arr = new Array();
      this.categoryF_arr = new Array();
      this.categoryS_arr = new Array();
      var _loc8_ = this.chat_xml.childNodes.length;
      var _loc5_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc3_;
      while(_loc5_ < _loc8_)
      {
         _loc2_ = this.chat_xml.childNodes[_loc5_];
         _loc4_ = _loc2_.attributes.id;
         if(_loc4_ == this.funkeyCatNum_num)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.childNodes.length)
            {
               this.categoryF_arr[_loc2_.childNodes[_loc3_].attributes.id] = _loc2_.childNodes[_loc3_];
               _loc3_ = _loc3_ + 1;
            }
         }
         else if(_loc4_ == this.smileCatNum_num)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.childNodes.length)
            {
               this.categoryS_arr[_loc2_.childNodes[_loc3_].attributes.id] = {url:_loc2_.childNodes[_loc3_].attributes.url,type:_loc2_.childNodes[_loc3_].attributes.type};
               _loc3_ = _loc3_ + 1;
            }
         }
         else
         {
            this.category_arr[_loc4_] = _loc2_;
         }
         _loc5_ = _loc5_ + 1;
      }
      this.categoryF_arr = this.reverseArray(this.categoryF_arr);
      this.categoryS_arr = this.reverseArray(this.categoryS_arr);
   }
   function initChatPhrases(__xml, __id, __msg)
   {
      var _loc8_ = __xml.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = __xml.childNodes[_loc3_];
         _loc4_ = __id != "" ? __id + ":" + _loc2_.attributes.id : _loc2_.attributes.id;
         _loc5_ = !(_loc2_.nodeName == "cat" || _loc2_.attributes.no != null) ? __msg + " " + _loc2_.attributes.txt : __msg;
         this.chat_array[_loc4_] = _loc5_;
         if(_loc2_.childNodes.length > 0)
         {
            this.initChatPhrases(_loc2_,_loc4_,_loc5_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function initSmileTab(Void)
   {
      var _loc5_ = 0;
      var _loc6_ = 26;
      this.categoryS_arr.reverse();
      var _loc2_;
      var _loc3_;
      var _loc4_;
      for(var _loc7_ in this.categoryS_arr)
      {
         _loc2_ = this.smileTab_mc.createEmptyMovieClip("smile_" + _loc5_.toString() + "_mc",_loc5_);
         _loc3_ = this.smileTab_mc["smile_" + (_loc5_ - 1).toString() + "_mc"];
         _loc2_._x = _loc5_ % 5 != 0 ? _loc3_._x + _loc3_._width + 4 : 18;
         _loc2_._y = !(_loc5_ != 0 && _loc5_ % 5 == 0) ? _loc6_ : (_loc6_ += _loc3_._height + 4);
         _loc4_ = Button(_loc2_.attachMovie("smile_btn","smile_btn",1));
         _loc2_.createEmptyMovieClip("container_mc",2).loadMovie(utils.storages.CStaticStorage.getData("PATH_MISC").toString() + this.categoryS_arr[_loc7_].url);
         _loc4_.onPress = function()
         {
            this._parent._x += 1;
            this._parent._y += 1;
         };
         _loc4_.onRelease = utils.delegate.DelegateX.create(this,this.addSmile,{i:_loc7_,cnt:_loc5_});
         _loc4_.onReleaseOutside = utils.delegate.DelegateX.create(this,this.addSmile,{i:_loc7_,cnt:_loc5_});
         _loc5_ = _loc5_ + 1;
      }
   }
   function clickOnHelp(Void)
   {
      this.root.popupMng_mc.openChatHelpPopup();
   }
   function clickOnBL(Void)
   {
      this.buddiesList_mc._visible = !this.buddiesList_mc._visible;
      if(this.buddiesList_mc._visible)
      {
         this.bl_btn.addHint(this.bl_opened_hint);
      }
      else
      {
         this.bl_btn.addHint(this.bl_closed_hint);
      }
   }
   function onSelectChatCategory(__num)
   {
      if(__num == this.currentCat_num)
      {
         this.removeAllChatMenu();
         return undefined;
      }
      this.createChatMenu(__num);
      this.group_mc.gotoAndStop(__num + 2);
   }
   function createChatMenu(__num)
   {
      this.removeAllChatMenu();
      this.currentCat_num = __num;
      if(__num == this.smileCatNum_num)
      {
         this.smileTab_mc._visible = !this.smileTab_mc._visible;
      }
      else
      {
         this.addMenuPopUp(this.category_arr[__num],0,__num);
      }
   }
   function addMenuPopUp(__xml, __i, __num, __type)
   {
      var _loc11_ = this["cM_" + __i.toString() + "_mc"] != null && __xml == this["cM_" + __i.toString() + "_mc"].data_xml;
      var _loc2_ = this.chatMenu_arr.length;
      while(_loc2_ >= __i)
      {
         this.removeChatMenu(this.chatMenu_arr[_loc2_].id);
         _loc2_ = _loc2_ - 1;
      }
      if(__xml.childNodes.length < 1 || _loc11_ && __type != "u" && __num != this.funkeyCatNum_num)
      {
         return undefined;
      }
      var _loc7_ = this.attachMovie("chatMenu_mc","cM_" + __i.toString() + "_mc",this.menuDepths_num + __i,this.menuObj_arr[__i]);
      var _loc6_;
      var _loc5_ = 0;
      var _loc4_ = 50;
      _loc2_ = 0;
      while(_loc2_ < __i)
      {
         _loc4_ += this.chatMenu_arr[_loc2_]._x + this.chatMenu_arr[_loc2_]._width;
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_;
      var _loc8_;
      if(__num == this.funkeyCatNum_num)
      {
         _loc10_ = this.root.DataMng.getNormalFunkeyByName(this.bitty_obj.name).id;
         _loc6_ = this.categoryF_arr[_loc10_];
         _loc5_ = 700;
      }
      else
      {
         _loc8_ = this.menuObj_arr[_loc2_]._x - (this.chatMenu_arr[__i - 1]._x + this.chatMenu_arr[__i - 1]._width);
         _loc5_ = __i != 0 ? 250 + (_loc8_ <= 0 ? 0 : _loc8_) : 250;
         _loc6_ = __xml;
      }
      if(_loc6_ == null)
      {
         return undefined;
      }
      _loc7_.parseXML(_loc6_,_loc5_);
      this.chatMenu_arr[this.menuObj_arr[__i].id] = _loc7_;
   }
   function removeChatMenu(__id)
   {
      var _loc2_ = this.chatMenu_arr[__id];
      _loc2_.removeMovieClip();
      delete this.chatMenu_arr[__id];
   }
   function removeAllChatMenu(Void)
   {
      var _loc3_ = this.chatMenu_arr.length;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         this.removeChatMenu(this.chatMenu_arr[_loc2_].id);
         _loc2_ = _loc2_ - 1;
      }
      this.smileTab_mc._visible = false;
      this.group_mc.gotoAndStop(1);
      this.chatBoard_mc.clearPhrase();
      this.currentCat_num = null;
   }
   function addPhrase(__obj, __menuId)
   {
      this.chatBoard_mc.addPhrase(__obj,__menuId);
   }
   function addSmile(__obj)
   {
      this.smileTab_mc["smile_" + __obj.cnt.toString() + "_mc"]._x = this.smileTab_mc["smile_" + __obj.cnt.toString() + "_mc"]._x - 1;
      this.smileTab_mc["smile_" + __obj.cnt.toString() + "_mc"]._y = this.smileTab_mc["smile_" + __obj.cnt.toString() + "_mc"]._y - 1;
      this.chatBoard_mc.addSmile(__obj.i.toString() + "#");
   }
   function setStatus(__n)
   {
      this.nStatus = __n;
      this.status_txt.text = this.root.MsgMng.getMsgById("chat_status_" + this.nStatus);
      this.on_btn._visible = this.nStatus == 0;
      this.off_btn._visible = this.nStatus == 1;
      this.root.UserPlugin.sendChangeChatStatus(String(__n));
   }
   function getStatus(Void)
   {
      return this.nStatus;
   }
   function setVisible(__bln)
   {
      this._visible = __bln;
      this.removeAllChatMenu();
   }
   function getNextChatMenuX(Void)
   {
      var _loc4_ = this.startX_num;
      var _loc5_ = this.chatMenu_arr.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.chatMenu_arr[_loc2_];
         _loc4_ += _loc3_._x + _loc3_._width;
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function updateBittyByte(__obj)
   {
      this.bitty_obj = __obj;
      if(this.group_mc._currentframe == 5 && this._visible)
      {
         this.addMenuPopUp(this.category_arr[this.funkeyCatNum_num],0,this.funkeyCatNum_num,"u");
      }
   }
   function reverseArray(__arr)
   {
      var _loc2_ = new Array();
      for(var _loc3_ in __arr)
      {
         _loc2_[_loc3_] = __arr[_loc3_];
      }
      return _loc2_;
   }
}
