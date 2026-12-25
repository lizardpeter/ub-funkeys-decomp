class controls.chat.CChatBoard extends MovieClip
{
   var aTabs;
   var activeTab;
   var cellSmile_arr;
   var chatBg_mc;
   var chat_txt;
   var csend_sfx;
   var fsend_sfx;
   var length;
   var max_y;
   var min_y;
   var onEnterFrame;
   var onMouseMove;
   var owner_mc;
   var phraseInfo_obj;
   var phraseSmile_mc;
   var phrase_arr;
   var phrase_str;
   var phrase_txt;
   var receive_sfx;
   var s_x;
   var send_btn;
   var slider_mc;
   var speak_btn;
   var tab_sfx;
   var SOUNDSXF_DEPTH = 20;
   var SML_DEPTH = 50;
   var TAB_DEPTH = 100;
   var ACTIVE_TAB_DEPTH = 500;
   var MAXCHATROWS = 50;
   var TAB_STARTY = -19.3;
   var TAB_STARTX = 31;
   var TAB_WIDTH = 130;
   var TAB_MINWIDTH = 20;
   var TAB_TOTALNWIDTH = 575;
   function CChatBoard()
   {
      super();
      this.onEnterFrame = function()
      {
         if(this.getBytesLoaded() >= this.getBytesTotal() && this._width > 0)
         {
            this.init();
            delete this.onEnterFrame;
         }
      };
   }
   function init(Void)
   {
      this.owner_mc = this._parent;
      this.aTabs = new Array();
      this.phrase_arr = new Array();
      this.phrase_str = "";
      this.phrase_txt.text = "";
      this.setDefTextFormat(this.phrase_txt);
      this.phraseInfo_obj = {fmt:this.phrase_txt.getTextFormat(),y:this.phrase_txt._y,h:this.phrase_txt._height};
      this.chat_txt.multiline = true;
      this.chat_txt.wordWrap = true;
      this.chat_txt.html = true;
      this.setDefTextFormat(this.chat_txt,15);
      this.chat_txt.htmlText = "";
      this.slider_mc._visible = false;
      this.s_x = this.slider_mc._x;
      this.min_y = 67;
      this.max_y = 15;
      this.length = this.min_y - this.max_y;
      this.cellSmile_arr = new Array();
      this.initEvent();
   }
   function initHint(Void)
   {
      this.send_btn.addHint(this.owner_mc.root.MsgMng.getMsgById("btn_chat_send"));
      this.speak_btn.addHint(this.owner_mc.root.MsgMng.getMsgById("btn_chat_speak"));
   }
   function initEvent(Void)
   {
      this.slider_mc.onPress = utils.delegate.DelegateX.create(this,this.onSliderPress);
      this.slider_mc.onRelease = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      this.slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      this.send_btn.onRelease = utils.delegate.DelegateX.create(this,this.onSendBtnClick);
      this.speak_btn.onRelease = utils.delegate.DelegateX.create(this,this.onSpeakBtnClick);
      this.send_btn.enabled = false;
      this.speak_btn.enabled = false;
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","fsend_sfx",this.SOUNDSXF_DEPTH + 1);
      this.attachMovie("soundfx_mc","csend_sfx",this.SOUNDSXF_DEPTH + 2);
      this.attachMovie("soundfx_mc","receive_sfx",this.SOUNDSXF_DEPTH + 3);
      this.attachMovie("soundfx_mc","tab_sfx",this.SOUNDSXF_DEPTH + 4);
      this.fsend_sfx.init("chat_fsend");
      this.csend_sfx.init("chat_csend");
      this.receive_sfx.init("chat_receive");
      this.tab_sfx.init("chat_invite");
   }
   function addPhrase(__obj, __menuId, __bln)
   {
      var _loc2_ = 2;
      while(_loc2_ >= __menuId)
      {
         this.phrase_arr.splice(_loc2_,1);
         _loc2_ = _loc2_ - 1;
      }
      this.phrase_arr[__menuId] = __obj;
      if(this.phrase_arr[__menuId - 1] != null && this.phrase_arr[__menuId - 1].str != "")
      {
         this.phrase_arr[__menuId - 1].del = " ";
      }
      var _loc3_ = "";
      _loc2_ = 0;
      while(_loc2_ < this.phrase_arr.length)
      {
         _loc3_ += this.phrase_arr[_loc2_].str + (!(this.phrase_arr[_loc2_ + 1] == null || this.phrase_arr[_loc2_].str == "") ? " " : this.phrase_arr[_loc2_].del);
         _loc2_ = _loc2_ + 1;
      }
      this.phrase_str = _loc3_.toUpperCase();
      this.checkFontSize(this.phrase_txt,_loc3_.toUpperCase(),this.phraseInfo_obj);
   }
   function addSmile(__str)
   {
      var _loc3_ = this.phrase_str.split("#");
      if(_loc3_.length == 1)
      {
         this.phrase_str = "";
         this.phrase_txt.text = "";
         this.phrase_txt.setTextFormat(this.phraseInfo_obj.fmt);
         this.phrase_txt.setNewTextFormat(this.phraseInfo_obj.fmt);
         this.phrase_txt._y = this.phraseInfo_obj.y;
      }
      if(_loc3_.length >= 8)
      {
         return undefined;
      }
      this.phrase_str += __str;
      if(this.phraseSmile_mc == null)
      {
         this.phraseSmile_mc = this.createEmptyMovieClip("phraseSmile_mc",this.SML_DEPTH);
         this.phraseSmile_mc._x = this.phrase_txt._x + 5;
         this.phraseSmile_mc._y = this.phrase_txt._y + this.phrase_txt._height / 2 - 9;
      }
      _loc3_ = this.phrase_str.split("#");
      var _loc7_ = 0;
      var _loc2_ = 0;
      var _loc4_;
      var _loc6_;
      var _loc5_;
      while(_loc2_ < _loc3_.length)
      {
         if(_loc7_ >= 25)
         {
            return undefined;
         }
         if(!(_loc3_[_loc2_] == null || _loc3_[_loc2_] == ""))
         {
            _loc4_ = "sm_" + _loc2_.toString() + "_mc";
            if(this.phraseSmile_mc[_loc4_] == null)
            {
               _loc6_ = _loc2_ != 0 ? this.phraseSmile_mc["sm_" + (_loc2_ - 1).toString() + "_mc"]._x + 22 : 0;
               _loc5_ = this.phraseSmile_mc.createEmptyMovieClip(_loc4_,_loc2_);
               _loc5_._x = _loc6_;
               _loc5_.createEmptyMovieClip("container_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + this.owner_mc.categoryS_arr[_loc3_[_loc2_]].url);
            }
            _loc7_ = _loc7_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addChatLine(__obj)
   {
      CLogger.trace("CChatBoard::addChatLine: " + __obj.msg);
      if(__obj.msg == "")
      {
         return undefined;
      }
      var _loc4_ = __obj.msg.split("#");
      var _loc5_;
      if(_loc4_.length > 1)
      {
         _loc5_ = "cell_" + this.cellSmile_arr.length + "_mc";
         this.chat_txt.htmlText += "<IMG id=\'" + _loc5_ + "\' src=\'smileCell_mc\' hspace=\'-2\' vspace=\'-3\'><font face=\'DefFont_b\' color=\'#B16200\'> </font><br>";
         this.cellSmile_arr.push({mc:this.chat_txt[_loc5_],name:__obj.name,arr:_loc4_});
      }
      else if(__obj.name == "")
      {
         this.chat_txt.htmlText += "<font face=\'DefFont_b\' color=\'#999999\'>" + __obj.msg + "</font><br>";
      }
      else
      {
         this.chat_txt.htmlText += "<font face=\'DefFont_b\' color=\'#B16200\'>" + __obj.name + ": </font><font face=\'DefFont_b\'>" + __obj.msg + "</font><br>";
      }
      var _loc2_ = 0;
      while(_loc2_ < this.cellSmile_arr.length)
      {
         this.addSmileCell(this.cellSmile_arr[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.slider_mc._visible = this.chat_txt.maxscroll > 2;
      this.chat_txt.scroll = this.chat_txt.maxscroll - 1;
      this.slider_mc._y = this.min_y;
   }
   function onSendBtnClick(Void)
   {
      CLogger.trace("CChatBoard::onSendBtnClick: ");
      var _loc2_ = this.phrase_str;
      var _loc3_ = this.phrase_str.split("...");
      if(this.phrase_arr.length > 0 && this.phrase_arr[this.phrase_arr.length - 1].del == "...")
      {
         return undefined;
      }
      this.phrase_str = "";
      this.phrase_txt.text = "";
      this.phrase_txt.setTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt.setNewTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt._y = this.phraseInfo_obj.y;
      this.owner_mc.removeAllChatMenu();
      this.phraseSmile_mc.removeMovieClip();
      this.phraseSmile_mc = null;
      this.fsend_sfx.playSound(1);
      this.sendBtnClick(this.activeTab.id,_loc2_);
   }
   function onSpeakBtnClick(Void)
   {
      CLogger.trace("CChatBoard::onSpeakBtnClick: ");
      var _loc2_ = this.phrase_str;
      var _loc3_ = this.phrase_str.split("...");
      if(this.phrase_arr.length > 0 && this.phrase_arr[this.phrase_arr.length - 1].del == "...")
      {
         return undefined;
      }
      this.phrase_str = "";
      this.phrase_txt.text = "";
      this.phrase_txt.setTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt.setNewTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt._y = this.phraseInfo_obj.y;
      this.owner_mc.removeAllChatMenu();
      this.phraseSmile_mc.removeMovieClip();
      this.phraseSmile_mc = null;
      this.csend_sfx.playSound(1);
      this.speakBtnClick(_loc2_);
   }
   function setDefTextFormat(__txt, __size)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      if(__size != null)
      {
         _loc1_.size = __size;
      }
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function checkFontSize(__txt, __str, __obj)
   {
      __txt.text = __str;
      this.phraseSmile_mc.removeMovieClip();
      this.phraseSmile_mc = null;
      __txt.setTextFormat(__obj.fmt);
      __txt.setNewTextFormat(__obj.fmt);
      __txt._y = __obj.y;
      if(__txt.textWidth <= __txt._width - 2)
      {
         return undefined;
      }
      var _loc4_ = __txt.getTextFormat();
      var _loc3_ = _loc4_.size;
      while(_loc3_ >= 8)
      {
         if(__txt.textWidth <= __txt._width - 2)
         {
            break;
         }
         _loc4_.size--;
         __txt.setTextFormat(_loc4_);
         _loc3_ = _loc3_ - 1;
      }
      __txt._y = __obj.y + ((__obj.y + __obj.h) / 2 - (__txt._y + __txt.textHeight) / 2);
   }
   function onSliderPress(Void)
   {
      this.slider_mc.startDrag(false,this.s_x,this.min_y,this.s_x,this.max_y);
      this.onMouseMove = utils.delegate.DelegateX.create(this,this.onSliderMove);
   }
   function onSliderMove(Void)
   {
      var _loc3_ = this.length / (this.chat_txt.maxscroll - 1);
      var _loc2_ = Math.abs(this.min_y - this.length - this.slider_mc._y);
      this.chat_txt.scroll = Math.round(_loc2_ / _loc3_);
   }
   function onSliderRelease(Void)
   {
      this.slider_mc.stopDrag();
      delete this.onMouseMove;
   }
   function getTotalTabs(Void)
   {
      return this.aTabs.length;
   }
   function createTab(type, name, id)
   {
      CLogger.trace("CChatBoard::createTab: type=" + type + " name=" + name + " id=" + id);
      var _loc8_ = new Object({type:type,name:name,id:id,aMsg:new Array(),enabled:true});
      var _loc4_ = this.attachMovie(type + "ChatTab_mc",type + "ChatTab" + id + "_mc",this.TAB_DEPTH - 1);
      var _loc2_ = _loc4_.name_txt;
      _loc4_._x = this.TAB_STARTX;
      _loc4_._y = this.TAB_STARTY;
      _loc2_.text = " " + name;
      this.setDefTextFormat(_loc2_);
      var _loc5_;
      var _loc3_;
      if(_loc2_.textWidth > _loc2_._width - 3)
      {
         _loc2_.text += "...";
         _loc5_ = _loc2_.textWidth;
         _loc3_ = _loc5_;
         while(_loc3_ >= 110)
         {
            if(_loc2_.textWidth <= _loc2_._width - 3)
            {
               break;
            }
            _loc2_.text = _loc2_.text.substring(_loc2_.text.length - 4,0) + "...";
            _loc3_ = _loc3_ - 1;
         }
      }
      _loc4_.gotoAndStop("off");
      _loc4_.tab_btn.addHint(name);
      _loc4_.tabName_btn.useHandCursor = false;
      _loc4_.tabName_btn.onRollOver = utils.delegate.DelegateX.create(this.owner_mc.root.toolBar_mc,this.owner_mc.root.toolBar_mc.showMessage,name);
      _loc4_.tabName_btn.onRollOut = utils.delegate.DelegateX.create(this.owner_mc.root.toolBar_mc,this.owner_mc.root.toolBar_mc.showMessage,"");
      _loc4_.tab_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnTab,id);
      _loc4_.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnCloseTab,id);
      _loc8_.tab_mc = _loc4_;
      return _loc8_;
   }
   function addFirstTab(type, name, id)
   {
      var _loc2_ = this.createTab(type,name,id);
      if(_loc2_ != null)
      {
         this.aTabs.unshift(_loc2_);
         if(this.aTabs.length == 1)
         {
            this.setActiveTab(_loc2_);
         }
         this.tab_sfx.playSound(1);
         this.arrangeTabs();
      }
      return _loc2_;
   }
   function addTab(type, name, id)
   {
      var _loc2_ = this.createTab(type,name,id);
      if(_loc2_ != null)
      {
         this.aTabs.push(_loc2_);
         if(this.aTabs.length == 1)
         {
            this.setActiveTab(_loc2_);
         }
         this.tab_sfx.playSound(1);
         this.arrangeTabs();
      }
      return _loc2_;
   }
   function removeTab(id)
   {
      var _loc2_ = this.getTabIndex(id);
      var _loc3_;
      if(_loc2_ != null)
      {
         _loc3_ = this.activeTab != null && this.aTabs[_loc2_] == this.activeTab;
         this.aTabs[_loc2_].tab_mc.removeMovieClip();
         this.aTabs.splice(_loc2_,1);
         if(_loc3_)
         {
            this.setActiveTab(this.aTabs[0]);
         }
         this.arrangeTabs();
      }
   }
   function removeAllTabs(Void)
   {
      var _loc3_ = this.aTabs.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.aTabs[_loc2_].tab_mc.removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this.aTabs = [];
      this.chat_txt.htmlText = "";
      this.chat_txt.scroll = this.chat_txt.maxscroll;
      this.phrase_txt.text = "";
      this.phrase_str = "";
      this.phrase_txt.setTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt.setNewTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt._y = this.phraseInfo_obj.y;
      this.cellSmile_arr.splice(0);
      this.phraseSmile_mc.removeMovieClip();
      this.phraseSmile_mc = null;
   }
   function getTab(id)
   {
      var _loc3_ = this.aTabs.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.aTabs[_loc2_].id == id)
         {
            return this.aTabs[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getTabIndex(id)
   {
      var _loc3_ = this.aTabs.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.aTabs[_loc2_].id == id)
         {
            return _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function disableTab(tab)
   {
      tab.enabled = false;
      tab.tab_mc.name_txt.textColor = 6710886;
      this.refreshBtns();
   }
   function enableTab(tab)
   {
      tab.enabled = true;
      tab.tab_mc.name_txt.textColor = 0;
      this.refreshBtns();
   }
   function refreshBtns(Void)
   {
      this.speak_btn.enabled = this.activeTab != null && this.activeTab.type != "f" && this.activeTab.enabled;
      this.send_btn.enabled = this.activeTab != null && this.activeTab.type == "f" && this.activeTab.enabled;
   }
   function setActiveTab(tab)
   {
      CLogger.trace("CChatBoard::setActiveTab: " + tab.id);
      if(this.activeTab != null)
      {
         this.activeTab.tab_mc.tab_btn.enabled = true;
         this.activeTab.tab_mc.tab_btn._visible = true;
         this.activeTab.tab_mc.gotoAndStop("off");
      }
      this.activeTab = tab;
      this.chat_txt.htmlText = "";
      this.cellSmile_arr.splice(0);
      var _loc3_;
      var _loc2_;
      if(this.activeTab == null)
      {
         this.chatBg_mc.gotoAndStop("f");
      }
      else
      {
         this.activeTab.tab_mc.tab_btn.enabled = false;
         this.activeTab.tab_mc.tab_btn._visible = false;
         this.activeTab.tab_mc.gotoAndStop("on");
         this.chatBg_mc.gotoAndStop(this.activeTab.type);
         _loc3_ = this.activeTab.aMsg.length;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.addChatLine(this.activeTab.aMsg[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         if(this.activeTab.tab_mc.flash_mc._visible)
         {
            this.activeTab.tab_mc.flash_mc._visible = false;
            this.activeTab.tab_mc.flash_mc.gotoAndStop(1);
         }
      }
      this.refreshBtns();
      this.arrangeTabs();
   }
   function arrangeTabs(Void)
   {
      CLogger.trace("CChatBoard::arrangeTabs: " + this.aTabs.length);
      var _loc5_ = this.aTabs.length;
      var _loc4_ = _loc5_ > 1 ? Math.ceil((this.TAB_TOTALNWIDTH - this.TAB_WIDTH - this.TAB_WIDTH) / (_loc5_ - 1)) : 0;
      _loc4_ = _loc4_ <= this.TAB_WIDTH ? (_loc4_ >= this.TAB_MINWIDTH ? _loc4_ : this.TAB_MINWIDTH) : this.TAB_WIDTH;
      var _loc3_ = this.TAB_STARTX;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         this.aTabs[_loc2_].tab_mc._x = _loc3_;
         this.aTabs[_loc2_].tab_mc.swapDepths(this.TAB_DEPTH + _loc2_);
         _loc3_ += this.activeTab != this.aTabs[_loc2_] ? _loc4_ : this.TAB_WIDTH;
         _loc2_ = _loc2_ + 1;
      }
      if(this.activeTab != null)
      {
         this.activeTab.tab_mc.swapDepths(this.ACTIVE_TAB_DEPTH);
      }
   }
   function clickOnTab(id)
   {
      CLogger.trace("CChatBoard::clickOnTab: " + id);
      this.setActiveTab(this.getTab(id));
      this.arrangeTabs();
   }
   function clickOnCloseTab(id)
   {
      CLogger.trace("CChatBoard::clickOnCloseTab: " + id);
      this.removeTab(id);
   }
   function addMsg(type, id, name, msg)
   {
      CLogger.trace("CChatBoard::addMsg: id=" + id + " name=" + name);
      if(name == null || msg == null)
      {
         return undefined;
      }
      var _loc4_ = {name:name,msg:msg};
      if(name != this.owner_mc.root.ArkOne.getUser().login)
      {
         this.receive_sfx.playSound(1);
      }
      var _loc2_ = this.getTab(id);
      if(_loc2_ == null && type == "f")
      {
         _loc2_ = this.addTab(type,name,id);
      }
      _loc2_.aMsg.push(_loc4_);
      if(_loc2_.aMsg.length > this.MAXCHATROWS)
      {
         _loc2_.aMsg.shift();
      }
      if(this.activeTab != null && _loc2_ == this.activeTab)
      {
         this.addChatLine(_loc4_);
      }
      else
      {
         CLogger.trace("CChatBoard::addMsg: tab.tab_mc.flash_mc._visible=" + _loc2_.tab_mc.flash_mc._visible);
         _loc2_.tab_mc.flash_mc._visible = true;
         _loc2_.tab_mc.flash_mc.play();
      }
      this.owner_mc.root.toolBar_mc.startFlashing();
   }
   function addSmileCell(__obj)
   {
      var _loc8_ = __obj.mc.createTextField("name_txt",0,0,0.5,1,1);
      _loc8_.autoSize = true;
      _loc8_.selectable = false;
      _loc8_.html = true;
      _loc8_.htmlText = "<font face=\'_sans\' color=\'#B16200\'>" + __obj.name + ":</font>";
      this.setDefTextFormat(_loc8_,15);
      var _loc9_ = _loc8_._y + (_loc8_.textHeight / 2 - 9) + (_loc8_._height - _loc8_.textHeight) / 2 + 0.5;
      var _loc2_ = 0;
      var _loc6_;
      var _loc5_;
      var _loc7_;
      var _loc3_;
      while(_loc2_ < __obj.arr.length)
      {
         _loc6_ = __obj.arr[_loc2_];
         if(!(_loc6_ == "" || _loc6_ == null))
         {
            _loc5_ = _loc2_ != 0 ? __obj.mc["smile_" + (_loc2_ - 1).toString() + "_mc"] : _loc8_;
            _loc7_ = _loc5_._x + (_loc5_._width != 0 ? _loc5_._width : 21) + 3;
            _loc3_ = __obj.mc.createEmptyMovieClip("smile_" + _loc2_.toString() + "_mc",_loc2_ + 1);
            _loc3_._x = Math.round(_loc7_);
            _loc3_._y = Math.round(_loc9_);
            _loc3_.createEmptyMovieClip("container_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + this.owner_mc.categoryS_arr[_loc6_].url);
         }
         _loc2_ = _loc2_ + 1;
      }
      __obj.mc._x = Math.round(__obj.mc._x);
      __obj.mc._y = Math.round(__obj.mc._y);
   }
   function clearPhrase(Void)
   {
      this.phrase_arr = new Array();
      this.phrase_str = "";
      this.phrase_txt.text = "";
      this.phrase_txt.setTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt.setNewTextFormat(this.phraseInfo_obj.fmt);
      this.phrase_txt._y = this.phraseInfo_obj.y;
      this.phraseSmile_mc.removeMovieClip();
      this.phraseSmile_mc = null;
   }
   function speakBtnClick(msg)
   {
   }
   function sendBtnClick(id, msg)
   {
   }
}
