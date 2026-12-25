class controls.popup.CMPGamePopUp extends CPopup
{
   var GamePlugin;
   var _nWaitingCnt;
   var _oOpponent;
   var _parent;
   var _visible;
   var acceptbtn_txt;
   var buddy_lb;
   var cancelbtn_txt;
   var challengebtn_txt;
   var challengebuddybtn_txt;
   var content_mc;
   var gameId;
   var gameinvite_txt;
   var isInvitee;
   var isWaitingForOpponent;
   var laterbtn_txt;
   var moveTime_num;
   var move_bln;
   var nobtn_txt;
   var notfound_txt;
   var oParams;
   var onEnterFrame;
   var opponentId;
   var owner;
   var randombtn_txt;
   var root;
   var sBID;
   var sFirstScreen;
   var sOpponentAnswer;
   var searching_txt;
   var singlebtn_txt;
   var waitingInt;
   var waiting_txt;
   var wontplaybtn_txt;
   var yesbtn_txt;
   function CMPGamePopUp()
   {
      super();
      this._visible = false;
      this.initMessages();
      this.loadContent();
      this.move_bln = false;
      this.isWaitingForOpponent = false;
      this.isInvitee = false;
   }
   function loadContent(Void)
   {
      this._nWaitingCnt = 0;
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "mpgame_popup.swf");
      this.onEnterFrame = function()
      {
         if(this.content_mc.getBytesTotal() == this.content_mc.getBytesLoaded() && this.content_mc._width > 0)
         {
            if(this.sFirstScreen != null && this.sFirstScreen != "")
            {
               if((this.sFirstScreen == "invite" || this.sFirstScreen == "rejected") && this._oOpponent == null)
               {
                  this._nWaitingCnt = this._nWaitingCnt + 1;
                  if(this._nWaitingCnt < 10)
                  {
                     return undefined;
                  }
                  this.clickOnClose();
               }
               this.content_mc.gotoAndStop(this.sFirstScreen);
            }
            this._visible = true;
            this.onEnterFrame = null;
         }
      };
   }
   function setOpponent(o)
   {
      this._oOpponent = new Object();
      for(var _loc3_ in o)
      {
         this._oOpponent[_loc3_] = o[_loc3_];
      }
   }
   function getOpponent(Void)
   {
      return this._oOpponent;
   }
   function initMessages(Void)
   {
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "mpgame_popup.swf");
      this.randombtn_txt = this.root.MsgMng.getMsgById("mpgame_btn1");
      this.challengebtn_txt = this.root.MsgMng.getMsgById("mpgame_btn2");
      this.singlebtn_txt = this.root.MsgMng.getMsgById("mpgame_btn3");
      this.cancelbtn_txt = this.root.MsgMng.getMsgById("mpgame_btn4");
      this.challengebuddybtn_txt = this.root.MsgMng.getMsgById("mpgame_btn5");
      this.searching_txt = this.root.MsgMng.getMsgById("mpgame_searching");
      this.waiting_txt = this.root.MsgMng.getMsgById("mpgame_waiting");
      this.yesbtn_txt = this.root.MsgMng.getMsgById("label_yes");
      this.nobtn_txt = this.root.MsgMng.getMsgById("label_no");
      this.notfound_txt = this.root.MsgMng.getMsgById("mpgame_noopponent");
      this.acceptbtn_txt = this.root.MsgMng.getMsgById("mpgame_btn6");
      this.laterbtn_txt = this.root.MsgMng.getMsgById("mpgame_btn7");
      this.wontplaybtn_txt = this.root.MsgMng.getMsgById("mpgame_btn8");
   }
   function setNewTextFormatForField(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
   function setLabelForMe(__btn, __txt, __state, __enabled)
   {
      var _loc6_ = __enabled != null ? __enabled : __btn.enabled;
      var _loc4_ = new Color(__btn);
      var _loc5_;
      if(_loc6_)
      {
         _loc5_ = {ra:100,rb:0,ga:100,gb:0,ba:100,bb:0,aa:100,ab:0};
      }
      else
      {
         _loc5_ = {ra:50,rb:0,ga:50,gb:0,ba:50,bb:0,aa:100,ab:0};
      }
      _loc4_.setTransform(_loc5_);
      this.setNewTextFormatForField(__txt);
      switch(__btn)
      {
         case this.content_mc.random_btn:
            __txt.text = this.randombtn_txt;
            break;
         case this.content_mc.challenge_btn:
            __txt.text = this.challengebtn_txt;
            break;
         case this.content_mc.single_btn:
            __txt.text = this.singlebtn_txt;
            break;
         case this.content_mc.cancel_btn:
            __txt.text = this.cancelbtn_txt;
            break;
         case this.content_mc.challengebuddy_btn:
            __txt.text = this.challengebuddybtn_txt;
            break;
         case this.content_mc.yes_btn:
            __txt.text = this.yesbtn_txt;
            break;
         case this.content_mc.no_btn:
            __txt.text = this.nobtn_txt;
            break;
         case this.content_mc.accept_btn:
            __txt.text = this.acceptbtn_txt;
            break;
         case this.content_mc.later_btn:
            __txt.text = this.laterbtn_txt;
            break;
         case this.content_mc.wontplay_btn:
            __txt.text = this.wontplaybtn_txt;
         default:
            return;
      }
   }
   function openGame(__mode, __oppId, __inviter)
   {
      CLogger.trace("CMPGamePopUp::openGame: " + __mode + "  " + __oppId + " " + __inviter);
      this.stopWaiting();
      if(__mode == "0")
      {
         this.openGameScreen(__mode,null);
         this.clickOnClose();
      }
      else if(__mode == "1")
      {
         this.opponentId = __oppId;
         this.sBID = !(this.sBID == null || this.sBID == "") ? this.sBID : "0";
         this.root.isInviter = !(this.opponentId == null || __inviter == null) ? __inviter : false;
         this.content_mc.gotoAndStop("searching");
         this.root.createGamePlugin(this.gameId,this.sBID,this.opponentId,this.oParams);
      }
   }
   function setGamePlugin(plugin)
   {
      CLogger.trace("CMPGamePopUp::setGamePlugin: " + plugin);
      this.GamePlugin = plugin;
   }
   function openMPGame(__opponent)
   {
      CLogger.trace("CMPGamePopUp::openMPGame: " + __opponent.n + " " + __opponent.pr);
      this.stopWaiting();
      this.openGameScreen("1",__opponent);
      this.owner.closePopup(this);
   }
   function openGameScreen(__mode, __opponent)
   {
      CLogger.trace("CMPGamePopUp::openGameScreen: " + __mode + " * " + this.oParams.room.id);
      var _loc3_ = this.root.DataMng.getGameData(this.gameId).xmlData;
      var _loc2_ = _loc3_.attributes.zone;
      if(this.oParams == null)
      {
         this.oParams = new Object({familiar:null,jammer:null});
      }
      this.oParams.id = this.gameId;
      this.oParams.zoneid = _loc2_;
      this.oParams.mode = __mode;
      this.oParams.GamePlugin = this.GamePlugin;
      this.oParams.oOpponent = __opponent;
      this.root.screenMng_mc.openNewScreen("game",this.oParams);
      if(this.oParams.jammer != null && this.oParams.owner != null)
      {
         this.oParams.owner.bitty_mc.removeJammer();
         this.oParams.owner.owner_mc.bitty_mc.removeJammer();
      }
   }
   function clickOnClose(Void)
   {
      this.stopWaiting();
      this.root.destroyGamePlugin();
      if(this.oParams.jammer != null && this.oParams.owner != null)
      {
         this.oParams.owner.bitty_mc.removeJammer();
         this.oParams.owner.owner_mc.bitty_mc.removeJammer();
      }
      this.owner.closePopup(this);
   }
   function initStartScreen(Void)
   {
      this.stopWaiting();
      this.isInvitee = false;
      if(this.GamePlugin != null)
      {
         this.root.destroyGamePlugin();
         this.sBID = null;
         this.opponentId = null;
      }
      if(this.root.ArkOne.getUser().logged)
      {
         this.content_mc.random_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnRandom);
         this.content_mc.challenge_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChallenge);
      }
      else
      {
         this.content_mc.random_btn.enabled = false;
         this.content_mc.challenge_btn.enabled = false;
      }
      this.content_mc.single_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnSingle);
      this.content_mc.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
   }
   function clickOnRandom(Void)
   {
      this.openGame("1");
   }
   function clickOnChallenge(Void)
   {
      this.content_mc.gotoAndStop("challenge");
   }
   function clickOnSingle(Void)
   {
      this.root.destroyGamePlugin();
      this.openGame("0");
   }
   function initChallengeScreen(Void)
   {
      this.stopWaiting();
      this.isInvitee = false;
      this.content_mc.buddy_lb._visible = false;
      this.content_mc.challengebuddy_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChallengeBuddy);
      this.content_mc.challengebuddy_btn.enabled = false;
      this.content_mc.cancel_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnCancelChallenge);
      this.content_mc.add_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnAddBuddy);
      this.setNewTextFormatForField(this.content_mc.name_txt);
      this.content_mc.name_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this.content_mc.name_txt.maxChars = 20;
      this.content_mc.buddy_lb.setStyle("borderStyle","solid");
      this.content_mc.buddy_lb.setStyle("borderColor",0);
      this.content_mc.buddy_lb.setStyle("selectionColor",4831186);
      this.content_mc.buddy_lb.cellRenderer = "buddyCell_mc";
      this.content_mc.buddy_lb.hScrollPolicy = "off";
      this.content_mc.buddy_lb.vScrollPolicy = "off";
      this.content_mc.buddy_lb.rowHeight = 24;
      this.content_mc.buddy_lb.setSize(this.content_mc.buddy_lb.width,216);
      this.content_mc.buddy_lb.multipleSelection = false;
      this.content_mc.buddy_lb.border_mc._visible = false;
      this.content_mc.buddy_lb.dataProvider = this.root.aBuddyList;
      this.content_mc.buddy_lb.vPosition = 0;
      this.content_mc.buddy_lb._visible = true;
      this.content_mc.up_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,-1);
      this.content_mc.down_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,1);
      this.content_mc.up_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.content_mc.down_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.content_mc.up_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.content_mc.down_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.content_mc.onSelectPlayer = function(__index)
      {
         this.buddy_lb.selectedIndex = __index;
         this._parent.updateChallengeBtn();
      };
   }
   function updateChallengeBtn(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      this.content_mc.challengebuddy_btn.enabled = _loc2_ != null && _loc2_.online == "1" && (_loc2_.status == "0" || _loc2_.status == "2" || _loc2_.status == "3");
   }
   function clickOnAddBuddy(Void)
   {
      var _loc2_ = this.content_mc.name_txt.text;
      var _loc3_;
      if(_loc2_ == "")
      {
         _loc3_ = this.root.MsgMng.getMsgById("buddy_add_noname");
         this.root.popupMng_mc.openPopup("small",_loc3_,5);
         return undefined;
      }
      if(_loc2_ == this.root.User.getName())
      {
         _loc3_ = this.root.MsgMng.getMsgById("buddy_add_r6");
         this.root.popupMng_mc.openPopup("small",_loc3_,5);
         return undefined;
      }
      this.root.UserPlugin.sendAddBuddy(_loc2_);
      this.content_mc.name_txt.text = "";
   }
   function clickOnChallengeBuddy(Void)
   {
      CLogger.trace("CMPGamePopUp::clickOnChallengeBuddy: " + this.root.User.sUserId);
      var _loc2_ = this.getSelectedPlayer();
      if(_loc2_ != null && _loc2_.online == "1" && (_loc2_.status == "0" || _loc2_.status == "2" || _loc2_.status == "3"))
      {
         this.openGame("1",_loc2_.id,true);
      }
   }
   function clickOnCancelChallenge(Void)
   {
      this.content_mc.gotoAndStop("start");
   }
   function onNavBtnPress(__num)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveList(__num);
   }
   function onNavBtnRelease(Void)
   {
      this.root.cteateTempFocus();
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
   function moveList(__num)
   {
      if(!this.move_bln)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         return undefined;
      }
      this.content_mc.buddy_lb.vPosition += __num;
      this.moveTime_num = _global.setTimeout(this,"moveList",200,__num);
   }
   function getSelectedPlayer(Void)
   {
      return this.content_mc.buddy_lb.selectedItem;
   }
   function initSearchingScreen(Void)
   {
      this.startWaiting(30,this.content_mc,"gotoAndStop","notfound");
      if(this.opponentId == null)
      {
         this.content_mc.msg_txt.text = this.searching_txt;
         this.content_mc.cancel_btn._visible = true;
         this.content_mc.cancel_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnCancelSearching);
      }
      else
      {
         this.content_mc.msg_txt.text = this.waiting_txt;
         this.content_mc.cancel_btn._visible = false;
      }
      this.setNewTextFormatForField(this.content_mc.msg_txt);
   }
   function clickOnCancelSearching(Void)
   {
      this.root.destroyGamePlugin();
      this.content_mc.gotoAndStop("start");
   }
   function initNotfoundScreen(Void)
   {
      this.stopWaiting();
      this.content_mc.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnYes);
      this.content_mc.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNo);
      this.content_mc.msg_txt.text = this.notfound_txt;
      this.setNewTextFormatForField(this.content_mc.msg_txt);
   }
   function clickOnYes(Void)
   {
      this.content_mc.gotoAndStop("searching");
   }
   function clickOnNo(Void)
   {
      this.stopWaiting();
      this.root.destroyGamePlugin();
      if(this.isInvitee)
      {
         this.clickOnClose();
      }
      else
      {
         this.content_mc.gotoAndStop("start");
      }
   }
   function initInviteScreen(Void)
   {
      this.startWaiting(20,this,"clickOnWontPlay");
      this.root.destroyGamePlugin();
      this.isInvitee = true;
      this.content_mc.accept_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnAccept);
      this.content_mc.later_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPlayLater);
      this.content_mc.wontplay_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnWontPlay);
      var _loc2_ = this.root.MsgMng.getMsgById("game_" + this.gameId);
      this.gameinvite_txt = this.root.MsgMng.getMsgById("mpgame_invite",[this._oOpponent.name,_loc2_]);
      this.content_mc.msg_txt.text = this.gameinvite_txt;
      this.setNewTextFormatForField(this.content_mc.msg_txt);
   }
   function clickOnAccept(Void)
   {
      CLogger.trace("CMPGamePopUp::clickOnAccept: ");
      this.stopWaiting();
      this.openGame("1",this._oOpponent.id,false);
   }
   function clickOnPlayLater(Void)
   {
      CLogger.trace("CMPGamePopUp::clickOnPlayLater: ");
      this.root.UserPlugin.sendInvitationResponse(this._oOpponent.id,"3",{p:this.root.DataMng.getGameData(this.gameId).sPID,bid:this.sBID,gid:this.gameId});
      this.clickOnClose();
   }
   function clickOnWontPlay(Void)
   {
      CLogger.trace("CMPGamePopUp::clickOnWontPlay: ");
      this.root.UserPlugin.sendInvitationResponse(this._oOpponent.id,"4",{p:this.root.DataMng.getGameData(this.gameId).sPID,bid:this.sBID,gid:this.gameId});
      this.clickOnClose();
   }
   function initRejectedScreen(Void)
   {
      this.stopWaiting();
      this.content_mc.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      if(this.root.ArkOne.getUser().logged)
      {
         this.content_mc.challenge_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChallenge);
      }
      else
      {
         this.content_mc.challenge_btn.enabled = false;
      }
      this.content_mc.single_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnSingle);
      switch(this.sOpponentAnswer)
      {
         case "2":
            this.content_mc.msg_txt.text = this.root.MsgMng.getMsgById("buddy_busy",[this._oOpponent.name]);
            break;
         case "3":
            this.content_mc.msg_txt.text = this._oOpponent.name + " SAYS:\n" + this.laterbtn_txt;
            break;
         case "4":
            this.content_mc.msg_txt.text = this._oOpponent.name + " SAYS:\n" + this.wontplaybtn_txt;
      }
      this.setNewTextFormatForField(this.content_mc.msg_txt);
   }
   function startWaiting(__t, __owner, __func, __arg)
   {
      this.stopWaiting();
      if(__t > 0)
      {
         this.waitingInt = _global.setTimeout(__owner,__func,__t * 1000,__arg);
         this.isWaitingForOpponent = true;
      }
   }
   function stopWaiting(Void)
   {
      _global.clearTimeout(this.waitingInt);
      this.isWaitingForOpponent = false;
   }
}
