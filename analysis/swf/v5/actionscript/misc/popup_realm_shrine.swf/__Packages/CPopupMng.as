class CPopupMng extends MovieClip
{
   var MPGamePopup_mc;
   var MsgMng;
   var _aMilestones;
   var _nMilestonesInt;
   var alert_sfx;
   var blockPopup_mc;
   var chatHelp_mc;
   var click_sfx;
   var closePopup_mc;
   var container_mc;
   var creepyPopup_mc;
   var disconnectPopup_mc;
   var fishingPopup_mc;
   var guide_mc;
   var menuPopup_mc;
   var milestonePopUp_mc;
   var onEnterFrame;
   var open_sfx;
   var popup_array;
   var postcardPopup_mc;
   var rccarPopup_mc;
   var sFrame;
   var sMsg;
   var selectPopup_mc;
   var stage;
   var unlockChatPopup_mc;
   var webRegistration_mc;
   var SOUND_DEPTHS = 1000;
   function CPopupMng()
   {
      super();
      this.stage = this._parent;
      this.popup_array = new Array();
      this._aMilestones = new Array();
      _global.setTimeout(this,"init",1000);
   }
   function init(Void)
   {
      this.MsgMng = this._parent.MsgMng;
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","open_sfx",this.SOUND_DEPTHS);
      this.attachMovie("soundfx_mc","click_sfx",this.SOUND_DEPTHS + 1);
      this.attachMovie("soundfx_mc","alert_sfx",this.SOUND_DEPTHS + 2);
      this.open_sfx.init("pop_up");
      this.click_sfx.init("click");
      this.alert_sfx.init("alert");
      this.MsgMng = this._parent.MsgMng;
   }
   function playPopUpSFX(Void)
   {
      this.open_sfx.playSound(1);
   }
   function playClickSFX(Void)
   {
      this.click_sfx.playSound(1);
   }
   function playAlertSFX(Void)
   {
      this.alert_sfx.playSound(1);
   }
   function openSmartPopup(sID, oParams)
   {
      CLogger.trace("PopupMng::openSmartPopup: " + sID + " " + oParams + " " + this[sID]);
      if(this[sID + "_mc"] != null)
      {
         return this[sID + "_mc"];
      }
      var _loc4_ = this.stage.DataMng.getSmartPopupByID(sID);
      var _loc6_;
      var _loc3_;
      var _loc5_;
      if(_loc4_ != null)
      {
         _loc6_ = this.popup_array.length != 0 ? this.popup_array[this.popup_array.length - 1].getDepth() + 1 : 1;
         _loc3_ = this.createEmptyMovieClip(sID + "_mc",_loc6_);
         _loc3_._visible = false;
         _loc3_.type = sID;
         _loc3_.oParams = oParams;
         _loc5_ = _loc3_.createEmptyMovieClip("content_mc",1);
         _loc5_.loadMovie(_loc4_._sURL);
      }
      return _loc3_;
   }
   function openPopup(__kind, __msg, __time, __okObject, __okEvent, __okArg, __okFun, __sound)
   {
      CLogger.trace("PopupMng::openPopup: " + __kind + " " + __msg + "  " + __time);
      if(__kind == null || __msg == null)
      {
         return undefined;
      }
      if((__kind == "small" || __kind == "big") && __msg == "")
      {
         return undefined;
      }
      var _loc6_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc4_ = !(__kind == "hoodwink" || __kind == "pinapple" || __kind == "coconut" || __kind == "white_gem" || __kind == "realm_gem") ? __kind : "hoodwink";
      var _loc5_ = !(_loc4_ == "small" || _loc4_ == "big") ? _loc4_ + "Popup_mc" : "popup" + _loc6_;
      if(this[_loc5_] != null)
      {
         return this[_loc5_];
      }
      var _loc3_ = this.attachMovie(_loc4_ + "Popup_mc",_loc5_,_loc6_,{_x:0,_y:0,_visible:false,type:__kind});
      this.addPopup(_loc3_,__sound);
      _loc3_.setMessage(__msg);
      _loc3_.setImage(__kind);
      _loc3_.setTimeoutToClose(__time);
      _loc3_.setOkEvent(__okObject,__okEvent,__okArg,__okFun);
      _loc3_._visible = true;
      return _loc3_;
   }
   function openFishingPopup(__okObject, __okEvent, __okArg, __pole)
   {
      if(this.fishingPopup_mc != null)
      {
         return this.fishingPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("fishingPopup_mc","fishingPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"fishing",zone_mc:__okObject,pole_mc:__pole});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg,__okEvent);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openCreepyPopup(__okObject, __okEvent, __okArg, __puddle)
   {
      if(this.creepyPopup_mc != null)
      {
         return this.creepyPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("creepyPopup_mc","creepyPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"creepy",zone_mc:__okObject,puddle_mc:__puddle});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg,__okEvent);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openPostcardPopup(__zone, __okObject, __okEvent, __okArg)
   {
      if(this.postcardPopup_mc != null)
      {
         return this.postcardPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("postcardPopup_mc","postcardPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"postcard",zone_str:__zone});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg,__okEvent);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openRCCarPopup(__zone, __okObject, __okEvent, __okArg)
   {
      if(this.rccarPopup_mc != null)
      {
         return this.rccarPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("rccarPopup_mc","rccarPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"rccar",zone_mc:__okObject});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg,__okEvent);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openDistractionPopup(__kind, __msg, num, __time, __okObject, __okEvent)
   {
      if(__kind == null || __msg == null)
      {
         return undefined;
      }
      if(this[__kind + "Popup_mc"] != null)
      {
         return this[__kind + "Popup_mc"];
      }
      var _loc4_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie(__kind + "Popup_mc",__kind + "Popup_mc",_loc4_,{_x:0,_y:0,_visible:false,type:"distraction"});
      this.addPopup(_loc2_);
      _loc2_.setTimeoutToClose(__time);
      _loc2_.setOkEvent(__okObject,__okEvent);
      _loc2_.sFrame = "part" + num;
      _loc2_.sMsg = __msg;
      _loc2_.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + __kind + ".swf");
      _loc2_.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            this.container_mc.msg_txt.text = this.sMsg;
            this.container_mc.gotoAndStop(this.sFrame);
            this._visible = true;
            this.onEnterFrame = null;
         }
      };
      return _loc2_;
   }
   function openCleverDistractionPopup(__kind)
   {
      if(this[__kind + "Popup_mc"] != null)
      {
         return this[__kind + "Popup_mc"];
      }
      var _loc4_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("cleverDistractionPopup_mc",__kind + "Popup_mc",_loc4_,{_x:0,_y:0,_visible:false,type:"distraction"});
      this.addPopup(_loc2_,"fteller");
      _loc2_.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + __kind + "_popup.swf");
      _loc2_.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            this._visible = true;
            this.onEnterFrame = null;
         }
      };
      return _loc2_;
   }
   function openMilestonePopup(__id, __zone, __okObject, __okEvent, __okArg, __scenario, __delay)
   {
      CLogger.trace("CPopupMng::openMilestonePopup: id=" + __id + " zone=" + __zone + " T=" + getTimer());
      this._aMilestones.push({id:__id,zone:__zone,okObject:__okObject,okEvent:__okEvent,okArg:__okArg,scenario:__scenario,delay:__delay});
      if(this._aMilestones.length == 1)
      {
         this.checkMilestoneQueue();
      }
   }
   function checkMilestoneQueue(Void)
   {
      _global.clearTimeout(this._nMilestonesInt);
      if(this._aMilestones.length == 0)
      {
         return undefined;
      }
      var _loc3_ = this.stage.screenMng_mc.getTop();
      if(!(this.stage.update_mc != null || this.milestonePopUp_mc != null || _loc3_ == null || _loc3_ != null && (!_loc3_.isReady || _loc3_.type == "game" || _loc3_.type == "main_menu")))
      {
         if(this.stage.User.findMilestone(this._aMilestones[0].id) == null)
         {
            this.stage.User.addMilestone(this._aMilestones[0].id,this._aMilestones[0].zone);
            if(this._aMilestones[0].id == "17")
            {
               this.stage.User.setDirtLevel(5);
            }
            this.showMilestonePopup(this._aMilestones[0].id,this._aMilestones[0].zone,this._aMilestones[0].okObject,this._aMilestones[0].okEvent,this._aMilestones[0].okArg,this._aMilestones[0].scenario,false);
         }
         this._aMilestones.shift();
      }
      var _loc4_;
      if(this._aMilestones.length > 0)
      {
         _loc4_ = this._aMilestones[0].delay != null ? this._aMilestones[0].delay : 10;
         this._nMilestonesInt = _global.setTimeout(this,"checkMilestoneQueue",_loc4_ * 1000);
      }
   }
   function showMilestonePopup(__id, __zone, __okObject, __okEvent, __okArg, __scenario)
   {
      CLogger.trace("CPopupMng::showMilestonePopup: id=" + __id + " zone=" + __zone);
      var _loc4_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("milestonePopUp_mc","milestonePopUp_mc",_loc4_,{_x:0,_y:0,_visible:false,type:"milestone",id:__id,zone:(__zone != null ? __zone : ""),scenario:__scenario});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg);
      this.stage.screenMng_mc.getTop().container.container.setActive(false);
   }
   function openStoryPopup(Void)
   {
      CLogger.trace("CPopupMng::openStoryPopup:");
      this.showMilestonePopup("1");
   }
   function clearMilestones(Void)
   {
      _global.clearTimeout(this._nMilestonesInt);
      this._aMilestones = new Array();
   }
   function openMenuPopUp(Void)
   {
      if(this.menuPopup_mc != null)
      {
         return this.menuPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("menuPopUp_mc","menuPopup_mc",_loc3_,{_x:0,_y:0,type:"menu"});
      this.addPopup(_loc2_);
      return _loc2_;
   }
   function openFightPopUp(__zone)
   {
      var _loc2_ = "FightPopUp_mc";
      if(__zone.sId == "racer")
      {
         _loc2_ = "PerilPopUp_mc";
      }
      else if(__zone.sId == "island")
      {
         _loc2_ = "NativePopUp_mc";
      }
      else if(__zone.sId == "night" || __zone.sId == "day")
      {
         _loc2_ = "VillainFightPopUp_mc";
      }
      else if(__zone.sId == "realm")
      {
         _loc2_ = "HeroFight_mc";
      }
      CLogger.trace("CPopupMng::openFightPopUp: zone=" + __zone.sId + " popup=" + _loc2_);
      if(this[_loc2_] != null)
      {
         return this[_loc2_];
      }
      var _loc5_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc4_ = this.attachMovie(_loc2_,_loc2_,_loc5_,{_x:0,_y:0,type:"fight",zone_mc:__zone});
      this.addPopup(_loc4_,"alert");
      return _loc4_;
   }
   function openSelectLayoutPopUp(__okObject, __okEvent, __param)
   {
      if(this.selectPopup_mc != null)
      {
         return this.selectPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("selectPopup_mc","selectPopup_mc",_loc3_,{_x:0,_y:0,type:"criblayout"});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent);
      return _loc2_;
   }
   function openClosePopup(Void)
   {
      if(this.closePopup_mc != null)
      {
         return this.closePopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("closePopup_mc","closePopup_mc",_loc3_,{_x:0,_y:0,type:"close"});
      this.addPopup(_loc2_,"");
      return _loc2_;
   }
   function openBuddyListPopup(__type, __time, __name, __id, __chatPluginMng, __args)
   {
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("buddyPopup_mc","buddyPopup" + _loc3_ + "_mc",_loc3_,{_x:0,_y:0,_visible:false,type_str:__type,buddy_name:__name,buddy_id:__id,chatPluginMng:__chatPluginMng,oParameters:__args});
      this.addPopup(_loc2_);
      _loc2_.setTimeoutToClose(__time);
      return _loc2_;
   }
   function openBlock(Void)
   {
      if(this.blockPopup_mc != null)
      {
         return this.blockPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("blockPopup_mc","blockPopup_mc",_loc3_,{_x:0,_y:0,type:"block"});
      this.addPopup(_loc2_,"");
      return _loc2_;
   }
   function openGuidePopup(Void)
   {
      if(this.guide_mc != null)
      {
         return this.guide_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("guide_mc","guide_mc",_loc3_,{_x:0,_y:0,type:"block"});
      this.addPopup(_loc2_,"");
      return _loc2_;
   }
   function openChatHelpPopup(Void)
   {
      if(this.chatHelp_mc != null)
      {
         return this.chatHelp_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("chathelpPopup_mc","chatHelp_mc",_loc3_,{_x:0,_y:0,type:"chathelp"});
      this.addPopup(_loc2_);
      return _loc2_;
   }
   function openWebRegPopup(__okObject, __okEvent, __okArg, __oParams)
   {
      if(this.webRegistration_mc != null)
      {
         return this.webRegistration_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("webRegistration_mc","webRegistration_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"webreg",oParams:__oParams});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject,__okEvent,__okArg,__okEvent);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openMPGamePopup(__gameId, __bid, __opponent, __showScreen, oParams)
   {
      CLogger.trace("CPopupMng::openMPGamePopup: gid=" + __gameId + " bid=" + __bid + " screen=" + __showScreen + " oParams=" + oParams.id);
      if(this.MPGamePopup_mc != null)
      {
         return this.MPGamePopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("MPGamePopup_mc","MPGamePopup_mc",_loc3_,{_x:0,_y:0,_visible:false,type:"mpgame",gameId:__gameId,sBID:__bid,sFirstScreen:__showScreen,oParams:oParams});
      _loc2_.setOpponent(__opponent);
      this.addPopup(_loc2_);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openDisconnectPopup(__screen)
   {
      CLogger.trace("CPopupMng::openDisconnectPopup: ");
      if(this.disconnectPopup_mc != null)
      {
         return this.disconnectPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("disconnectPopup_mc","disconnectPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,root:this.stage,type:"disconnect",screen:__screen});
      this.addPopup(_loc2_);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openUnlockChatPopup(__id)
   {
      CLogger.trace("CPopupMng::openUnlockChatPopup: ");
      if(this.unlockChatPopup_mc != null)
      {
         return this.unlockChatPopup_mc;
      }
      var _loc3_ = this.popup_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("unlockChatPopup_mc","unlockChatPopup_mc",_loc3_,{_x:0,_y:0,_visible:false,root:this.stage,type:"unlockChat",id:__id});
      _loc2_.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_GAME","")) + "chat_" + __id + "_prev.jpg");
      _loc2_.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
         {
            this._visible = true;
            this.onEnterFrame = null;
         }
      };
      _loc2_.setMessage(this.MsgMng.getMsgById("chat_unlock"));
      this.addPopup(_loc2_);
      return _loc2_;
   }
   function closeBlock(Void)
   {
      this.removePopup(this.blockPopup_mc);
   }
   function closePopupByName(__name)
   {
      this.closePopup(this[__name + "Popup_mc"]);
   }
   function closePopup(__win, __type)
   {
      CLogger.trace("CPopupMng::closePopup: " + __win);
      if(__win == null)
      {
         return undefined;
      }
      _global.clearTimeout(__win.timeout);
      if(__type != "time")
      {
         this.playClickSFX();
      }
      var _loc4_;
      if(__win.type != null)
      {
         switch(__win.type)
         {
            case "milestone":
               _loc4_ = this.stage.screenMng_mc.getTop();
               if(_loc4_ != null)
               {
                  _loc4_.container.container.setActive(true);
               }
               break;
            case "fishing":
               this.stage.cursor_mc.setActive(true);
               this.stage.cursor_mc.setCursor("passive");
         }
      }
      this.removePopup(__win);
   }
   function closeAll(Void)
   {
      var _loc3_ = this.popup_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.closePopup(this.popup_array[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.popup_array = new Array();
   }
   function addPopup(__win, __sound)
   {
      if(__win == null)
      {
         return undefined;
      }
      this.popup_array.push(__win);
      if(__sound == null)
      {
         this.playPopUpSFX();
      }
      else
      {
         this.playAlertSFX();
      }
   }
   function removePopup(__win)
   {
      if(__win == null)
      {
         return undefined;
      }
      var _loc4_ = this.popup_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.popup_array[_loc2_] == __win)
         {
            this.popup_array.splice(_loc2_,1);
            __win.removeMovieClip();
            __win = null;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getPopupByType(__type)
   {
      if(__type == null)
      {
         return null;
      }
      var _loc3_ = this.popup_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.popup_array[_loc2_].type != null && this.popup_array[_loc2_].type == __type)
         {
            return this.popup_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function onConnectStatus(connected)
   {
      var _loc3_ = this.popup_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.popup_array[_loc2_].content_mc.code_mc.onConnectStatus(connected);
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateBittyByte(oNewFunkey)
   {
      var _loc3_ = this.popup_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.popup_array[_loc2_].content_mc.code_mc.onChangeFunkey(oNewFunkey);
         _loc2_ = _loc2_ + 1;
      }
   }
}
