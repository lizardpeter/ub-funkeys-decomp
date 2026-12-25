class quests.CQuestPopUp extends CSmartPopup
{
   var _QMng;
   var _aBtnLabels;
   var _aQuests;
   var _mcExtContent;
   var _mcPopup;
   var _mcRoot;
   var _mcSmartPopup;
   var _nCurrQuest;
   var _oQuest;
   var attachMovie;
   var fail_sfx;
   var getNextHighestDepth;
   var gotoAndStop;
   var init_sfx;
   var max_y;
   var min_y;
   var oTimeEvent;
   var onEnterFrame;
   var onMouseMove;
   var sl_length;
   var sliderBg_mc;
   var slider_mc;
   var start_x;
   var success_sfx;
   var txtField;
   function CQuestPopUp()
   {
      super();
      this._QMng = this._mcRoot.QuestMng;
      this.init();
   }
   function init(Void)
   {
      CLogger.trace("CQuestPopUp::init: " + this);
      this._mcPopup._visible = false;
      this._mcPopup.type = "quest";
      this.initSounds();
      this._oQuest = this._mcPopup.oParams;
      if(this._oQuest == null || this._oQuest._sShowMode != null && this._oQuest._sShowMode == "short")
      {
         this.showList();
      }
      else
      {
         this.showQuest();
      }
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","init_sfx",this.getNextHighestDepth());
      this.init_sfx.init("quest_init");
      this.attachMovie("soundfx_mc","fail_sfx",this.getNextHighestDepth());
      this.fail_sfx.init("quest_fail");
      this.attachMovie("soundfx_mc","success_sfx",this.getNextHighestDepth());
      this.success_sfx.init("quest_success");
   }
   function showList(Void)
   {
      this._aQuests = this._QMng.getActiveQuests();
      this._nCurrQuest = 0;
      var _loc2_;
      if(this._oQuest != null)
      {
         _loc2_ = 0;
         while(_loc2_ < this._aQuests.length)
         {
            if(this._aQuests[_loc2_]._sID == this._oQuest._sID)
            {
               this._nCurrQuest = _loc2_;
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      this._mcSmartPopup.gotoAndStop("list");
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._mcSmartPopup.expand_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnExpand);
      this._mcSmartPopup.expand_btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_more"));
      this._mcSmartPopup.prev_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPrev);
      this._mcSmartPopup.prev_btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_prev"));
      this._mcSmartPopup.next_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNext);
      this._mcSmartPopup.next_btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_next"));
      this._mcSmartPopup.close1_btn.onRelease = utils.delegate.DelegateX.create(this,this.closePopup);
      this._mcSmartPopup.close1_btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_close"));
      this.showQuestShort();
      this._mcPopup._visible = true;
   }
   function showQuestShort(Void)
   {
      CLogger.trace("CQuestPopUp::showQuestShort: ");
      if(this._aQuests[this._nCurrQuest] == null)
      {
         return undefined;
      }
      this._mcSmartPopup.title_txt.text = this._aQuests[this._nCurrQuest]._sName;
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this._mcSmartPopup.desc1_txt.text = this._aQuests[this._nCurrQuest]._sReminder + "\n";
      this.setDefaultFont(this._mcSmartPopup.desc1_txt);
      this._mcSmartPopup.count_txt.text = String(this._nCurrQuest + 1 + "/" + this._aQuests.length);
      this.setDefaultFont(this._mcSmartPopup.count_txt);
      this.initScroll(this._mcSmartPopup.desc1_txt);
      this.checkTimer(this._aQuests[this._nCurrQuest]);
   }
   function showQuest(Void)
   {
      CLogger.trace("CQuestPopUp::showQuest: " + this._oQuest._sState);
      this._mcExtContent.removeMovieClip();
      if(this._oQuest._sState == "0" || this._oQuest._sState == "1" || this._oQuest._sState == "4")
      {
         this._mcExtContent = this._mcSmartPopup.createEmptyMovieClip("mcContent",100);
         this._mcExtContent._x = 463;
         this._mcExtContent._y = 103;
         this._mcExtContent.loadMovie(this._oQuest._sURL);
         this.onEnterFrame = function()
         {
            var _loc2_;
            if(this._mcExtContent.getBytesTotal() == this._mcExtContent.getBytesLoaded())
            {
               _loc2_ = this._oQuest._sState != "4" ? "start" : "complete";
               this._mcExtContent.gotoAndStop(_loc2_);
               this.onEnterFrame = null;
            }
         };
      }
      this._mcSmartPopup.gotoAndStop("s" + this._oQuest._sState);
      this._mcSmartPopup.back_btn.useHandCursor = false;
      var _loc2_ = "";
      if(this._oQuest._sState == "0")
      {
         this._aBtnLabels.accept_btn = "ACCEPT";
         this._aBtnLabels.decline_btn = "DECLINE";
         this._mcSmartPopup.accept_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnAccept);
         this._mcSmartPopup.decline_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnDecline);
         this._mcSmartPopup.close2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnDecline);
         this.init_sfx.playSound(1);
         _loc2_ = this._oQuest._sAssign;
      }
      else
      {
         this._aBtnLabels.close_btn = "CLOSE";
         this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
         this._mcSmartPopup.close2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
         if(this._oQuest._sState == "1")
         {
            if(this._oQuest._sAnswer != null && this._oQuest._bCheckAnswer)
            {
               this._mcSmartPopup.desc2_txt._height = 170;
               this._mcSmartPopup.check_btn._visible = true;
               this._mcSmartPopup.answer_mc._visible = true;
               this.setDefaultFont(this._mcSmartPopup.answer_mc.answer_txt);
               if(this._oQuest._sAnswerRestrict == null || this._oQuest._sAnswerRestrict == "")
               {
                  this._mcSmartPopup.answer_mc.answer_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
               }
               else
               {
                  this._mcSmartPopup.answer_mc.answer_txt.restrict = this._oQuest._sAnswerRestrict;
               }
               this._aBtnLabels.check_btn = "CHECK";
               this._mcSmartPopup.check_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnCheckAnswer);
               Selection.setFocus(this._mcSmartPopup.answer_mc.answer_txt);
            }
            else
            {
               this._mcSmartPopup.check_btn._visible = false;
               this._mcSmartPopup.answer_mc._visible = false;
            }
            _loc2_ = this._oQuest._sAssign;
         }
         else if(this._oQuest._sState == "3")
         {
            this.fail_sfx.playSound(1);
            _loc2_ = this._oQuest._sFail;
         }
         else if(this._oQuest._sState == "4")
         {
            this.success_sfx.playSound(1);
            _loc2_ = this._oQuest._sComplete;
         }
      }
      this._mcSmartPopup.close2_btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_close"));
      this._mcSmartPopup.title_txt.text = this._oQuest._sName;
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this._mcSmartPopup.desc2_txt.text = _loc2_ + "\n";
      this.setDefaultFont(this._mcSmartPopup.desc2_txt);
      this.initScroll(this._mcSmartPopup.desc2_txt);
      this.checkTimer(this._oQuest);
      this._mcPopup._visible = true;
   }
   function checkTimer(oQuest)
   {
      var oTimeEvent;
      var _loc3_ = this._QMng.getEventsByQuest(oQuest);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_]._sName == "time")
         {
            oTimeEvent = _loc3_[_loc2_];
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(oTimeEvent != null && oTimeEvent._nTimeTotal > 0)
      {
         this._mcSmartPopup.timer_mc.oTimeEvent = oTimeEvent;
         this._mcSmartPopup.timer_mc.onEnterFrame = function()
         {
            var _loc2_ = Math.floor(100 * this.oTimeEvent._nTime / this.oTimeEvent._nTimeTotal);
            var _loc3_ = _loc2_ != 0 ? (_loc2_ <= 100 ? _loc2_ : 100) : 1;
            this.gotoAndStop(_loc3_);
         };
         this._mcSmartPopup.timer_mc._btn.addHint(this._mcRoot.MsgMng.getMsgById("popup_quest_timer"));
         this._mcSmartPopup.timer_mc._visible = true;
      }
      else
      {
         this._mcSmartPopup.timer_mc.onEnterFrame = null;
         this._mcSmartPopup.timer_mc.oTimeEvent = null;
         this._mcSmartPopup.timer_mc._visible = false;
      }
   }
   function clickOnCheckAnswer(Void)
   {
      var _loc2_ = this._mcSmartPopup.answer_mc.answer_txt.text.toUpperCase();
      var _loc3_ = this._oQuest._sAnswer;
      if(_loc2_ == "")
      {
         this._mcRoot.popupMng_mc.openPopup("small","YOU FORGOT TO ENTER YOUR ANSWER!",5);
         return undefined;
      }
      if(_loc2_ == _loc3_)
      {
         this._QMng.checkEvents("correctanswer",this._oQuest._sID);
      }
      else
      {
         this._QMng.checkEvents("incorrectanswer",this._oQuest._sID);
      }
      this.showQuest();
   }
   function clickOnExpand(Void)
   {
      this._oQuest = this._aQuests[this._nCurrQuest];
      this._oQuest._bCheckAnswer = false;
      this.showQuest();
   }
   function clickOnPrev(Void)
   {
      if(this._aQuests.length == 1)
      {
         return undefined;
      }
      this._nCurrQuest = this._nCurrQuest != 0 ? this._nCurrQuest - 1 : this._aQuests.length - 1;
      this.showQuestShort();
   }
   function clickOnNext(Void)
   {
      if(this._aQuests.length == 1)
      {
         return undefined;
      }
      this._nCurrQuest = this._nCurrQuest != this._aQuests.length - 1 ? this._nCurrQuest + 1 : 0;
      this.showQuestShort();
   }
   function clickOnAccept(Void)
   {
      this._QMng.startQuest(this._oQuest._sID);
      _global.setTimeout(this._QMng,"checkEvents",500,"closequestpopup",this._oQuest._sID);
      this.startHenchmen();
      this.closePopup();
   }
   function clickOnDecline(Void)
   {
      this._QMng.declineQuest(this._oQuest._sID);
      _global.setTimeout(this._QMng,"checkEvents",500,"closequestpopup",this._oQuest._sID);
      this.startHenchmen();
      this.closePopup();
   }
   function clickOnClose(Void)
   {
      _global.setTimeout(this._QMng,"checkEvents",500,"closequestpopup",this._oQuest._sID);
      this.startHenchmen();
      this.closePopup();
   }
   function startHenchmen(Void)
   {
      var _loc2_ = this._mcRoot.screenMng_mc.getTop();
      if(_loc2_ != null)
      {
         _loc2_.container.container.bitty_mc.setActive(true);
         this._oQuest._mcBot.setActive(true);
         if(_loc2_.type == "zone")
         {
            _loc2_.container.container.henchmanContinueHunting();
         }
      }
   }
   function initScroll(txt)
   {
      CLogger.trace("CQuestPopUp::initScroll: " + txt);
      this.slider_mc = this._mcSmartPopup.slider_mc;
      this.sliderBg_mc = this._mcSmartPopup.sliderBg_mc;
      this.txtField = txt;
      this.slider_mc._visible = false;
      this.sliderBg_mc._visible = false;
      this.start_x = this.slider_mc._x;
      if(this._mcSmartPopup.desc1_txt == this.txtField)
      {
         this.min_y = 245;
         this.max_y = 220;
      }
      else
      {
         this.min_y = 452;
         this.max_y = 300;
      }
      this.sl_length = this.min_y - this.max_y;
      this.slider_mc._y = this.max_y;
      this.slider_mc.onPress = utils.delegate.DelegateX.create(this,this.onSliderPress);
      this.slider_mc.onRelease = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      this.slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      _global.setTimeout(this,"refreshSlider",50);
   }
   function refreshSlider(Void)
   {
      CLogger.trace("CQuestPopUp::refreshSlider: " + this.txtField.maxscroll);
      this.slider_mc._visible = this.txtField.maxscroll > 1;
      this.sliderBg_mc._visible = this.txtField.maxscroll > 1;
   }
   function onSliderPress(Void)
   {
      CLogger.trace("CQuestPopUp::onSliderPress:");
      this.slider_mc.startDrag(false,this.start_x,this.min_y,this.start_x,this.max_y);
      this.onMouseMove = utils.delegate.DelegateX.create(this,this.onSliderMove);
   }
   function onSliderMove(Void)
   {
      var _loc3_ = this.sl_length / (this.txtField.maxscroll - 1);
      var _loc2_ = Math.abs(this.min_y - this.sl_length - this.slider_mc._y);
      this.txtField.scroll = Math.round(_loc2_ / _loc3_) + 1;
   }
   function onSliderRelease(Void)
   {
      this.slider_mc.stopDrag();
      delete this.onMouseMove;
   }
}
