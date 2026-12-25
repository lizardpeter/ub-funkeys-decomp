class CPopupMng extends MovieClip
{
   var SOUND_DEPTHS = 1000;
   function CPopupMng()
   {
      super();
      this.stage = this._parent;
      this.popup_array = new Array();
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc", "open_sfx", this.SOUND_DEPTHS);
      this.attachMovie("soundfx_mc", "click_sfx", this.SOUND_DEPTHS + 1);
      this.attachMovie("soundfx_mc", "alert_sfx", this.SOUND_DEPTHS + 2);
      this.open_sfx.init("pop_up");
      this.click_sfx.init("click");
      this.alert_sfx.init("alert");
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
   function openPopup(__kind, __msg, __time, __okObject, __okEvent, __okArg, __okFun, __sound) /*: 15 5 4 7 11 13 10 14 12 */
   {
      if(__kind == undefined || __msg == undefined)
      {
         return;
      }
      var _loc3_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie(__kind + "Popup_mc", "popup" + _loc3_, _loc3_, {_x: 0, _y: 0, _visible: false});
      this.addPopup(_loc2_, __sound);
      _loc2_.setMessage(__msg);
      _loc2_.setTimeoutToClose(__time);
      _loc2_.setOkEvent(__okObject, __okEvent, __okArg, __okFun);
      _loc2_._visible = true;
      return _loc2_;
   }
   function openDistractionPopup(__kind, __msg, num, __time, __okObject, __okEvent) /*: 13 9 6 3 10 11 12 */
   {
      if(__kind == undefined || __msg == undefined)
      {
         return;
      }
      var _loc4_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie(__kind + "Popup_mc", "popup" + _loc4_, _loc4_, {_x: 0, _y: 0, _visible: false});
      this.addPopup(_loc2_);
      _loc2_.setMessage(__msg, true);
      _loc2_.setTimeoutToClose(__time);
      _loc2_.setOkEvent(__okObject, __okEvent);
      if(num == 1)
      {
         _loc2_.gotoAndStop("one");
      }
      else if(num == 2)
      {
         _loc2_.gotoAndStop("two");
      }
      else if(num == 3)
      {
         _loc2_.gotoAndStop("three");
      }
      else if(num == 4)
      {
         _loc2_.gotoAndStop("four");
      }
      else if(num == 5)
      {
         _loc2_.gotoAndStop("five");
      }
      _loc2_._visible = true;
      return _loc2_;
   }
   function openMilestonePopup(__id, __zone, __okObject, __okEvent, __okArg, __scenario) /*: 16 9 4 5 14 13 15 */
   {
      CLogger.trace("CPopupMng::openMilestonePopup: " + __id + " " + __zone);
      var _loc3_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie("milestonePopUp_mc", "popup" + _loc3_, _loc3_, {_x: 0, _y: 0, _visible: false, id: __id, zone: __zone == null ? "" : __zone, scenario: __scenario});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject, __okEvent, __okArg);
      if(__okObject != null)
      {
         __okObject.setActive(false);
      }
      return _loc2_;
   }
   function openMenuPopUp(Void) /*: 6 0 */
   {
      var _loc3_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie("menuPopUp_mc", "menuPopup_mc", _loc3_, {_x: 0, _y: 0});
      this.addPopup(_loc2_);
      return _loc2_;
   }
   function openFightPopUp(__zone) /*: 8 7 */
   {
      var _loc2_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc3_ = this.attachMovie("FightPopUp_mc", "popup" + _loc2_, _loc2_, {_x: 0, _y: 0, zone_mc: __zone});
      this.addPopup(_loc3_, "alert");
      return _loc3_;
   }
   function openSelectLayoutPopUp(__okObject, __okEvent, __param) /*: 9 6 8 7 */
   {
      var _loc3_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie("selectPopup_mc", "popup" + _loc3_, _loc3_, {_x: 0, _y: 0});
      this.addPopup(_loc2_);
      _loc2_.setOkEvent(__okObject, __okEvent);
      _loc2_.initParam(__param);
      return _loc2_;
   }
   function openBlock(Void) /*: 6 0 */
   {
      var _loc3_ = this.popup_array.length == 0 ? 1 : this.getNextHighestDepth();
      var _loc2_ = this.attachMovie("blockPopup_mc", "blockPopup_mc", _loc3_, {_x: 0, _y: 0});
      this.addPopup(_loc2_, "");
      return _loc2_;
   }
   function closeBlock(Void)
   {
      this.removePopup(this.blockPopup_mc);
   }
   function closePopupByName(__name)
   {
      if(__name == undefined)
      {
         return;
      }
      this.removePopup(this[__name + "Popup_mc"]);
   }
   function closePopup(__win, __type)
   {
      if(__win == undefined)
      {
         return;
      }
      _global.clearTimeout(__win.timeout);
      if(__type != "time")
      {
         this.playClickSFX();
      }
      this.removePopup(__win);
   }
   function closeAll(Void)
   {
      var _loc3_ = this.popup_array.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.closePopup(this.popup_array[_loc2_]);
      }
      this.popup_array = new Array();
   }
   function addPopup(__win, __sound)
   {
      if(__win == undefined)
      {
         return;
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
      if(__win == undefined)
      {
         return;
      }
      var _loc4_ = this.popup_array.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(this.popup_array[_loc2_] == __win)
         {
            __win.removeMovieClip();
            this.popup_array.splice(_loc2_, 1);
            __win = null;
            return;
         }
      }
   }
}
