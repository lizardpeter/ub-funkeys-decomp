class quests.CQuestMng
{
   var _aEvents;
   var _aMEvents;
   var _aQuestTypes;
   var _aQuests;
   var _mcPopupMng;
   var _mcRoot;
   var _xData;
   var _VERSION = "3.2.01";
   function CQuestMng(r)
   {
      this._mcRoot = r;
      this._mcPopupMng = this._mcRoot.popupMng_mc;
      this._aQuests = new Array();
      this._aEvents = new Array();
      this._aMEvents = new Array();
   }
   function init(Void)
   {
      this._aQuests = new Array();
      this._aEvents = new Array();
      var _loc6_ = this._xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = this._xData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         switch(_loc4_)
         {
            case "quest_types":
               this.setQuestTypes(_loc2_);
               break;
            case "quest":
               _loc5_ = new quests.CQuest(this,_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function reset(Void)
   {
      var _loc4_ = this._aQuests.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         this._aQuests[_loc3_].onDestroy();
         _loc3_ = _loc3_ + 1;
      }
      this._aQuests = new Array();
      this._aEvents = new Array();
      _loc4_ = this._aMEvents.length;
      _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         _global.clearTimeout(this._aMEvents[_loc3_].nTimeout);
         _loc3_ = _loc3_ + 1;
      }
      this._aMEvents = new Array();
   }
   function setData(xData)
   {
      this._xData = xData;
   }
   function getData(Void)
   {
      return this._xData;
   }
   function setQuestTypes(xData)
   {
      this._aQuestTypes = new Array();
      var _loc5_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc0_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         if((_loc0_ = _loc4_) === "type")
         {
            this._aQuestTypes[_loc2_.attributes.id] = _loc2_.attributes.name;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function addQuest(oQuest)
   {
      if(oQuest == null)
      {
         return undefined;
      }
      this._aQuests.push(oQuest);
   }
   function removeQuest(oQuest)
   {
      if(oQuest == null)
      {
         return undefined;
      }
      var _loc3_ = this._aQuests.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aQuests[_loc2_] == oQuest)
         {
            this._aQuests[_loc2_].onDestroy();
            this._aQuests[_loc2_] = null;
            this._aQuests.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeQuestByID(data)
   {
      var _loc4_;
      if(typeof data == "string")
      {
         _loc4_ = data;
      }
      if(typeof data != "object")
      {
         return undefined;
      }
      _loc4_ = data.attributes.id;
      var _loc3_ = this.getQuestByID(_loc4_);
      if(_loc3_ != null)
      {
         this.removeQuest(_loc3_);
      }
   }
   function getQuestByID(sId)
   {
      if(sId == null || sId == "")
      {
         return undefined;
      }
      var _loc3_ = this._aQuests.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aQuests[_loc2_]._sID == sId)
         {
            return this._aQuests[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getActiveQuests(Void)
   {
      var _loc3_ = new Array();
      var _loc4_ = this._aQuests.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this._aQuests[_loc2_]._bActive)
         {
            _loc3_.push(this._aQuests[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function addEvent(oEvent)
   {
      if(oEvent == null)
      {
         return undefined;
      }
      this._aEvents.push(oEvent);
   }
   function removeEvent(oEvent)
   {
      if(oEvent == null)
      {
         return undefined;
      }
      var _loc3_ = this._aEvents.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aEvents[_loc2_] == oEvent)
         {
            this._aEvents[_loc2_] = null;
            this._aEvents.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function existsEvent(oEvent)
   {
      if(oEvent == null)
      {
         return false;
      }
      var _loc3_ = this._aEvents.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aEvents[_loc2_] == oEvent)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeEventsByQuestID(data)
   {
      var _loc4_;
      if(typeof data == "string")
      {
         _loc4_ = data;
      }
      else
      {
         if(typeof data != "object")
         {
            return undefined;
         }
         _loc4_ = data.attributes.id;
      }
      var _loc3_ = this._aEvents.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aEvents[_loc2_]._Quest._sID == _loc4_)
         {
            this._aEvents[_loc2_] = null;
            this._aEvents.splice(_loc2_,1);
            _loc2_ = _loc2_ - 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeEventByParams(xData)
   {
      var _loc9_ = xData.attributes.id;
      var _loc5_ = xData.attributes.ev_name;
      var _loc6_ = xData.attributes.ev_loc;
      var _loc7_ = this.getQuestByID(_loc9_);
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if(_loc7_ != null)
      {
         _loc3_ = this.getEventsByQuest(_loc7_);
         _loc4_ = _loc3_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            if(_loc3_[_loc2_]._sName == _loc5_ && _loc3_[_loc2_]._sLocation == _loc6_)
            {
               this.removeEvent(_loc3_[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function getEventsByQuest(oQuest)
   {
      var _loc3_ = new Array();
      if(oQuest == null)
      {
         return _loc3_;
      }
      var _loc4_ = this._aEvents.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this._aEvents[_loc2_]._Quest == oQuest)
         {
            _loc3_.push(this._aEvents[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function checkEvents(sName, sID)
   {
      if(sName == null || sName == "")
      {
         return undefined;
      }
      var _loc6_ = this.getCurrentLocation();
      this.checkMundatoryEvents(sName,_loc6_);
      var _loc4_ = new Array();
      var _loc3_ = this._aEvents.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._aEvents[_loc2_]._sName == sName.toLowerCase())
         {
            if(this.isActualEvent(this._aEvents[_loc2_],sID,_loc6_))
            {
               _loc4_.push(this._aEvents[_loc2_]);
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc4_.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.runIt(_loc4_[_loc2_].getData());
         _loc2_ = _loc2_ + 1;
      }
   }
   function isActualEvent(oEvent, sID, sLocation)
   {
      if(oEvent == null)
      {
         return false;
      }
      if(this.checkLocation(oEvent._sLocation,sLocation) == false)
      {
         return false;
      }
      var _loc6_ = false;
      var _loc5_;
      var _loc4_;
      switch(oEvent._sName)
      {
         case "time":
            _loc6_ = this.isActualTimeEvent(oEvent);
            if(_loc6_)
            {
               _loc5_ = this._mcRoot.toolBar_mc.chatMng_mc.getStatus();
               if(_loc5_ == 2 || _loc5_ == 4 || this._mcRoot.popupMng_mc.getPopupByType("fight") != null || this._mcRoot.popupMng_mc.getPopupByType("mpgame") != null)
               {
                  _loc6_ = false;
               }
            }
            break;
         case "enter":
            _loc6_ = this.isActualTimeEvent(oEvent);
            break;
         case "catch":
            _loc6_ = true;
            break;
         case "missbot":
            _loc6_ = sID != null && sID == oEvent._sID;
            break;
         case "getitem":
            _loc6_ = sID != null && sID == oEvent._sID;
            if(_loc6_)
            {
               this.saveItemForQuest(oEvent,sID,sLocation,this.getCurrentZone().sId);
            }
            break;
         case "checkitem":
            _loc4_ = this._mcRoot.User.findItem(sID);
            if(_loc4_ != null && Number(_loc4_.attributes.total) > 0)
            {
               _loc6_ = true;
            }
            break;
         case "correctanswer":
            _loc6_ = sID != null && sID == oEvent._sID;
            break;
         case "incorrectanswer":
            _loc6_ = sID != null && sID == oEvent._sID;
            break;
         case "logout":
            _loc6_ = true;
            break;
         case "closequestpopup":
            _loc6_ = sID != null && sID == oEvent._sID;
      }
      return _loc6_;
   }
   function isActualTimeEvent(oEvent)
   {
      if(oEvent._oTime.sType == null)
      {
         return true;
      }
      var _loc13_ = new Date();
      var _loc3_ = _loc13_.getDay();
      var _loc5_ = this._mcRoot.User.getTimeAsMinutes(_loc13_);
      var _loc14_ = 60;
      var _loc9_ = _loc14_ * 24;
      var _loc15_ = oEvent._oTime.sType;
      var _loc7_ = oEvent._oTime.aValues.slice();
      var _loc10_ = this._mcRoot.User.getQuest(oEvent._Quest._sID);
      var _loc4_ = _loc10_ != null ? parseInt(_loc10_.attributes.time) : 0;
      var _loc6_ = new Date(_loc4_ * 60 * 1000);
      var _loc17_ = _loc10_ != null ? _loc10_.attributes.r : 0;
      var _loc8_;
      var _loc2_;
      var _loc11_;
      var _loc16_;
      switch(_loc15_)
      {
         case "dow":
            _loc8_ = _loc7_.length;
            _loc2_ = 0;
            while(_loc2_ < _loc8_)
            {
               if(String(_loc3_) == _loc7_[_loc2_])
               {
                  if(_loc3_ != _loc6_.getDay() && _loc5_ > _loc4_)
                  {
                     return true;
                  }
                  if(_loc3_ == _loc6_.getDay() && _loc5_ - _loc4_ > 6 * _loc9_)
                  {
                     return true;
                  }
               }
               _loc2_ = _loc2_ + 1;
            }
            break;
         case "minutes":
            _loc11_ = _loc5_ - _loc4_;
            _loc16_ = parseInt(_loc7_[0]);
            oEvent._nTime = _loc11_ >= 0 ? _loc11_ : 0;
            if(_loc11_ >= _loc16_)
            {
               return true;
            }
            break;
         case "hours":
            if(_loc5_ - _loc4_ >= parseInt(_loc7_[0]) * _loc14_)
            {
               return true;
            }
      }
      return false;
   }
   function checkAction(xData)
   {
      CLogger.trace("QuestMng::checkAction: " + xData);
      if(xData == null)
      {
         return undefined;
      }
      var _loc4_ = xData.nodeName.toLowerCase();
      var _loc0_;
      var _loc3_;
      if((_loc0_ = _loc4_) === "action")
      {
         _loc3_ = xData.attributes.name;
         if(this[_loc3_] != null)
         {
            this[_loc3_](xData);
         }
      }
   }
   function checkEvent(xData)
   {
      CLogger.trace("QuestMng::checkEvent: " + xData);
      if(xData == null)
      {
         return undefined;
      }
      var _loc3_ = xData.attributes.id;
      var _loc5_ = xData.attributes.loc;
      var _loc4_ = xData.attributes.event;
      this.checkEvents(_loc4_,_loc3_);
   }
   function initQuest(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc3_);
      if(_loc2_ != null)
      {
         _loc2_.init();
      }
   }
   function openQuest(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc3_);
      if(_loc2_ != null)
      {
         _loc2_._bCheckAnswer = false;
         this.openQuestPopup(_loc2_);
      }
   }
   function declineQuest(data)
   {
      var _loc4_;
      if(typeof data == "string")
      {
         _loc4_ = data;
      }
      else
      {
         if(typeof data != "object")
         {
            return undefined;
         }
         _loc4_ = data.attributes.id;
      }
      var _loc3_ = this.getQuestByID(_loc4_);
      if(_loc3_ != null)
      {
         _loc3_.declineQuest();
      }
   }
   function startQuest(data)
   {
      var _loc4_;
      if(typeof data == "string")
      {
         _loc4_ = data;
      }
      else
      {
         if(typeof data != "object")
         {
            return undefined;
         }
         _loc4_ = data.attributes.id;
      }
      var _loc2_ = this.getQuestByID(_loc4_);
      if(_loc2_ != null)
      {
         if(!_loc2_._bActive)
         {
            _loc2_.startQuest();
            this.saveStatistics(_loc4_,_loc2_._sState);
            this._mcRoot.toolBar_mc.showQuest(true);
         }
      }
   }
   function failQuest(data)
   {
      var _loc3_;
      if(typeof data == "string")
      {
         _loc3_ = data;
      }
      else
      {
         if(typeof data != "object")
         {
            return undefined;
         }
         _loc3_ = data.attributes.id;
      }
      var _loc2_ = this.getQuestByID(_loc3_);
      if(_loc2_ != null)
      {
         if(_loc2_._bActive)
         {
            _loc2_.failQuest();
            this.openQuestPopup(_loc2_);
            this._mcRoot.toolBar_mc.showQuest(false);
            if(_loc2_._bAutoInit)
            {
               this.runIt(new XML("<event name=\"closequestpopup\" id=\"" + _loc3_ + "\" loc=\"*\"><action name=\"initQuest\" id=\"" + _loc3_ + "\"/></event>"));
            }
         }
      }
   }
   function completeQuest(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc3_);
      var _loc4_;
      if(_loc2_ != null)
      {
         if(_loc2_._bActive)
         {
            _loc2_.completeQuest();
            this.saveStatistics(_loc3_,_loc2_._sState);
            this.openQuestPopup(_loc2_);
            this._mcRoot.toolBar_mc.showQuest(false);
            _loc4_ = utils.xml.CXMLUtils.findChildByName(xData,"rewards",true);
            if(_loc4_ != null)
            {
               this.rewardUser(_loc4_);
            }
            if(_loc2_._bAutoInit)
            {
               this.runIt(new XML("<event name=\"closequestpopup\" id=\"" + _loc3_ + "\" loc=\"*\"><action name=\"initQuest\" id=\"" + _loc3_ + "\"/></event>"));
            }
         }
      }
   }
   function rewardUser(xData)
   {
      var _loc3_ = xData.childNodes.length;
      var _loc5_ = 0;
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc8_;
      var _loc4_;
      while(_loc5_ < _loc3_)
      {
         _loc2_ = xData.childNodes[_loc5_];
         _loc7_ = _loc2_.nodeName.toLowerCase();
         switch(_loc7_)
         {
            case "money":
               _loc6_ = _loc2_.attributes.currency;
               _loc8_ = parseInt(_loc2_.attributes.value);
               this._mcRoot.User.changeBalance(_loc8_,_loc6_);
               break;
            case "item":
               _loc4_ = _loc2_.attributes.id;
               _loc3_ = parseInt(_loc2_.attributes.cnt);
               _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
               if(_loc4_ != null && _loc4_ != "" && _loc3_ > 0)
               {
                  this._mcRoot.User.addItem(_loc4_,_loc3_);
               }
               break;
            case "artefact":
               _loc4_ = _loc2_.attributes.id;
               if(_loc4_ != null && _loc4_ != "")
               {
                  this._mcRoot.popupMng_mc.openPopup(_loc4_,this._mcRoot.MsgMng.getMsgById("get_" + _loc4_));
                  this._mcRoot.User.setArtefact("gem",_loc4_);
               }
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function addQuestItem(xData)
   {
      var _loc2_ = this._mcRoot.screenMng_mc.getTop();
      if(_loc2_ != null)
      {
         if(xData.attributes.loc == null)
         {
            _loc2_.container.container.awardItem(xData.attributes.id);
         }
         else
         {
            _loc2_.container.container.addQuestItem(xData);
         }
      }
   }
   function checkQuestItem(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc2_ = Number(xData.attributes.cnt);
      _loc2_ = !isNaN(_loc2_) ? _loc2_ : 0;
      var _loc3_ = this._mcRoot.User.findItem(_loc5_);
      if(_loc3_ != null && Number(_loc3_.attributes.total) == _loc2_)
      {
         this.runIt(xData);
      }
   }
   function removeQuestItem(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc6_ = Number(xData.attributes.cnt);
      _loc6_ = !isNaN(_loc6_) ? _loc6_ : 0;
      var _loc9_ = this._mcRoot.User.removeItem(_loc5_,_loc6_);
      var _loc7_ = xData.attributes.qid;
      CLogger.trace("removeQuestItem quest ID " + _loc7_);
      if(_loc7_ == null)
      {
         return undefined;
      }
      var _loc4_ = this._mcRoot.User.getQuest(_loc7_);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.childNodes.length)
      {
         _loc2_ = _loc4_.childNodes[_loc3_];
         if(_loc2_.nodeName == "artefact")
         {
            if(_loc2_.attributes.item == _loc5_)
            {
               _loc2_.removeNode();
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function checkResult(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc6_ = xData.attributes.r;
      var _loc2_ = this._mcRoot.User.getQuest(_loc5_);
      var _loc3_ = _loc2_ != null ? _loc2_.attributes.r : "0";
      if(_loc3_ == _loc6_)
      {
         this.runIt(xData);
      }
   }
   function saveItemForQuest(oEvent, sID, sLocation, sZone)
   {
      CLogger.trace("QuestMng::saveItemForQuest: " + sID + " | " + sLocation + " | " + sZone);
      var _loc4_ = this._mcRoot.User.getQuest(oEvent._Quest._sID);
      var _loc11_;
      var _loc8_;
      var _loc7_;
      var _loc3_;
      var _loc2_;
      if(_loc4_ == null)
      {
         _loc4_ = this._mcRoot.User.setQuest(oEvent._Quest._sID,oEvent._Quest._sState);
         _loc11_ = new XML();
         _loc8_ = _loc11_.createElement("artefact");
         _loc8_.attributes.loc = sLocation;
         _loc8_.attributes.zone = sZone;
         _loc8_.attributes.cnt = "1";
         _loc8_.attributes.item = sID;
         _loc4_.appendChild(_loc8_);
      }
      else
      {
         _loc7_ = false;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.childNodes.length)
         {
            _loc2_ = _loc4_.childNodes[_loc3_];
            if(_loc2_.nodeName == "artefact")
            {
               if(_loc2_.attributes.item == sID && _loc2_.attributes.loc == sLocation)
               {
                  _loc2_.attributes.cnt = 1;
                  _loc7_ = true;
                  break;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         if(!_loc7_)
         {
            _loc11_ = new XML();
            _loc8_ = _loc11_.createElement("artefact");
            _loc8_.attributes.loc = sLocation;
            _loc8_.attributes.zone = sZone;
            _loc8_.attributes.cnt = "1";
            _loc8_.attributes.item = sID;
            _loc4_.appendChild(_loc8_);
         }
      }
   }
   function checkInQuestItem(xData)
   {
      var _loc11_ = xData.attributes.id;
      var _loc7_ = xData.attributes.item;
      var _loc6_ = xData.attributes.loc;
      var _loc12_ = xData.attributes.cnt;
      var _loc8_ = this.getCurrentZone().sId;
      var _loc4_ = this._mcRoot.User.getQuest(_loc11_);
      var _loc5_ = "0";
      var _loc9_;
      var _loc3_;
      var _loc2_;
      if(_loc4_ != null)
      {
         _loc9_ = _loc4_.childNodes.length;
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc2_ = _loc4_.childNodes[_loc3_];
            if(_loc2_.nodeName == "artefact")
            {
               if(_loc2_.attributes.item == _loc7_ && (_loc2_.attributes.loc == _loc6_ || _loc2_.attributes.zone == _loc8_))
               {
                  _loc5_ = _loc2_.attributes.cnt;
                  break;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      if(_loc5_ == _loc12_)
      {
         this.runIt(xData);
      }
   }
   function checkInQuestItemsTotal(xData)
   {
      CLogger.trace("QuestMng::checkInQuestItemsTotal: " + xData);
      var _loc10_ = xData.attributes.id;
      var _loc6_ = xData.attributes.item;
      var _loc9_ = parseInt(xData.attributes.cnt);
      var _loc5_ = this._mcRoot.User.getQuest(_loc10_);
      var _loc4_ = 0;
      var _loc7_;
      var _loc3_;
      var _loc2_;
      if(_loc5_ != null)
      {
         _loc7_ = _loc5_.childNodes.length;
         _loc3_ = 0;
         while(_loc3_ < _loc7_)
         {
            _loc2_ = _loc5_.childNodes[_loc3_];
            if(_loc2_.nodeName == "artefact")
            {
               if(_loc2_.attributes.item == _loc6_)
               {
                  _loc4_ += parseInt(_loc2_.attributes.cnt);
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      CLogger.trace("QuestMng::checkInQuestItemsTotal: " + _loc4_ + " : " + _loc9_);
      if(_loc4_ == _loc9_)
      {
         this.runIt(xData);
      }
   }
   function checkArtefact(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc4_ = xData.attributes.artid;
      var _loc2_ = false;
      var _loc0_;
      if((_loc0_ = _loc4_) === "hoodwink")
      {
         _loc2_ = this._mcRoot.User.hasTalisman();
      }
      if(_loc2_)
      {
         this.runIt(xData);
      }
   }
   function giveArtefact(xData)
   {
      var _loc4_ = xData.attributes.id;
      var _loc2_ = xData.attributes.artid;
      var _loc0_;
      if((_loc0_ = _loc2_) === "hoodwink")
      {
         this._mcRoot.User.setTalisman(false);
      }
   }
   function addQuestBot(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc6_ = xData.attributes.loc;
      if(this.checkLocation(_loc6_,this.getCurrentLocation()) == false)
      {
         return undefined;
      }
      var _loc2_ = this.getQuestByID(_loc5_);
      var _loc4_ = this._mcRoot.screenMng_mc.getTop();
      if(_loc2_ != null && _loc4_ != null)
      {
         _loc2_._mcBot = _loc4_.container.container.addQuestBot(xData);
         _loc2_._mcBot.isQuestBot = true;
         _loc2_._mcBot._xQuestData = xData;
         _loc2_._mcBot._oQuest = _loc2_;
      }
   }
   function convertBot(xData)
   {
      var _loc4_ = xData.attributes.id;
      var _loc3_ = Boolean(Number(xData.attributes.isbot));
      var _loc2_ = this.getQuestByID(_loc4_);
      if(_loc2_._mcBot != null)
      {
         _loc2_._mcBot.isQuestBot = _loc3_;
         if(_loc3_)
         {
            _loc2_._mcBot.addQuestIcon();
         }
         else
         {
            _loc2_._mcBot._aQuestPath = null;
            _loc2_._mcBot._sBotPhrase = null;
            _loc2_._mcBot.removeQuestIcon();
         }
      }
   }
   function walkQuestBot(xData)
   {
      var _loc15_ = xData.attributes.id;
      var _loc18_ = xData.attributes.botid;
      var _loc16_ = xData.attributes.path;
      var _loc14_ = Number(xData.attributes.loop);
      var _loc17_ = !_loc14_ ? 1500 : 5000;
      var _loc12_ = this.getQuestByID(_loc15_);
      var _loc8_;
      var _loc10_;
      var _loc4_;
      var _loc9_;
      var _loc11_;
      var _loc5_;
      var _loc3_;
      if(_loc12_ != null)
      {
         _loc8_ = new Array();
         _loc10_ = _loc16_.split(",");
         _loc9_ = _loc10_.length;
         _loc11_ = !_loc14_ ? 1 : random(_loc14_ - 2) + 2;
         _loc5_ = 0;
         while(_loc5_ < _loc11_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc9_)
            {
               _loc4_ = _loc10_[_loc3_].split(":");
               _loc8_.push({x:_loc4_[0],y:_loc4_[1]});
               _loc3_ = _loc3_ + 1;
            }
            _loc5_ = _loc5_ + 1;
         }
         CLogger.trace("QuestMng::walkQuestBot: " + _loc11_ + "  " + _loc9_ + "  " + _loc12_._mcBot._aQuestPath.length);
         CLogger.trace("QuestMng::walkQuestBot: " + xData);
         if(_loc8_.length > 0)
         {
            if(_loc14_)
            {
               _loc12_._mcBot._xQuestWalkingData = xData;
            }
            else
            {
               _loc12_._mcBot._xQuestData = xData;
            }
            _loc12_._mcBot.isWalker = false;
            _global.setTimeout(this,"startQuestBotWalking",_loc17_,_loc12_._mcBot,_loc8_);
         }
         else
         {
            _loc12_._mcBot._aQuestPath = null;
         }
      }
   }
   function startQuestBotWalking(mcBot, pathArray)
   {
      if(mcBot == null || mcBot._xQuestData == null)
      {
         return undefined;
      }
      mcBot._aQuestPath = pathArray;
      mcBot.isWalker = true;
      mcBot.walking();
   }
   function removeQuestBot(xData)
   {
      var _loc5_ = xData.attributes.id;
      var _loc6_ = xData.attributes.botid;
      var _loc3_ = this.getQuestByID(_loc5_);
      var _loc2_;
      if(_loc3_ != null && _loc3_._mcBot != null)
      {
         _loc2_ = this._mcRoot.screenMng_mc.getTop();
         if(_loc2_ != null)
         {
            _loc2_.container.container.removeQuestBot(xData);
         }
      }
   }
   function openPortal(xData)
   {
      var _loc6_ = xData.attributes.id;
      var _loc5_ = xData.attributes.zoneid;
      var _loc4_ = this.getQuestByID(_loc6_);
      var _loc3_;
      var _loc2_;
      if(_loc4_ != null)
      {
         _loc3_ = this._mcRoot.screenMng_mc.getTop();
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.container.container.getPortalByName(_loc5_);
            if(_loc2_ != null)
            {
               _loc2_.container_mc.openPortal(_loc4_._mcBot);
            }
         }
      }
   }
   function openObject(xData)
   {
      var _loc6_ = xData.attributes.id;
      var _loc5_ = xData.attributes.objectid;
      var _loc4_ = _loc5_.split(":");
      var _loc7_ = this.getQuestByID(_loc6_);
      var _loc2_;
      var _loc3_;
      if(_loc7_ != null)
      {
         _loc2_ = this._mcRoot.screenMng_mc.getTop();
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.container.container.getActiveObjectByParams(_loc4_[0],_loc4_[1]);
            if(_loc3_ != null)
            {
               _loc2_.container.container.activeObject(_loc3_);
            }
         }
      }
   }
   function mandatoryEvent(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      var _loc3_ = new Object();
      _loc3_.nTimeout = _global.setTimeout(this,"runMundatoryEvent",Number(xData.attributes.t) * 60 * 1000,_loc3_);
      _loc3_.sLocation = xData.attributes.loc;
      _loc3_.sEvent = xData.attributes.event;
      _loc3_.sQuestID = xData.attributes.id;
      _loc3_.xData = xData;
      this._aMEvents.push(_loc3_);
      if(xData.attributes.msg != null)
      {
         this._mcRoot.toolBar_mc.showMessage(xData.attributes.msg);
      }
   }
   function runMundatoryEvent(oEvent)
   {
      if(oEvent != null)
      {
         _global.clearTimeout(oEvent.nTimeout);
         if(oEvent.xData != null)
         {
            this.runIt(oEvent.xData);
         }
      }
   }
   function checkMundatoryEvents(sEvent, sLocation)
   {
      var _loc4_ = this._aMEvents.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         if(this._aMEvents[_loc3_].sEvent == sEvent && this._aMEvents[_loc3_].sLocation == sLocation)
         {
            _global.clearTimeout(this._aMEvents[_loc3_].nTimeout);
            this._aMEvents.splice(_loc3_,1);
            _loc3_ = _loc3_ - 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function updateQuestResource(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      var _loc4_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc4_);
      if(_loc2_ != null)
      {
         _loc2_.setResources(xData);
      }
   }
   function reinitHunting(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      var _loc3_ = parseInt(xData.attributes.t);
      var _loc2_;
      if(!isNaN(_loc3_))
      {
         _loc2_ = this.getCurrentZone();
         if(_loc2_ != null)
         {
            _loc2_.container.container.henchmanStopHunting();
            _loc2_.container.container.initHunting(_loc3_);
         }
      }
   }
   function stopHunting(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      var _loc2_ = this.getCurrentZone();
      if(_loc2_ != null)
      {
         _loc2_.container.container.henchmanStopHunting();
      }
   }
   function runIt(xData)
   {
      CLogger.trace("QuestMng::runIt: " + xData);
      if(xData == null)
      {
         return undefined;
      }
      if(xData.attributes.loop)
      {
         this.checkAction(xData);
         return undefined;
      }
      var _loc7_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc7_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         switch(_loc4_)
         {
            case "event":
               _loc5_ = new quests.CQuestEvent(this,this.getQuestByID(_loc2_.attributes.id),_loc2_);
               this.addEvent(_loc5_);
               break;
            case "action":
               this.checkAction(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function showQuest(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc3_);
      if(_loc2_ != null)
      {
         _loc2_._bCheckAnswer = false;
         this.openQuestPopup(_loc2_);
      }
   }
   function checkAnswer(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getQuestByID(_loc3_);
      if(_loc2_ != null)
      {
         _loc2_._bCheckAnswer = true;
         this.openQuestPopup(_loc2_);
      }
   }
   function openQuestPopup(oParams)
   {
      var _loc2_ = this._mcPopupMng.getPopupByType("quest");
      if(_loc2_ != null)
      {
         this._mcPopupMng.closePopup(_loc2_);
      }
      oParams._sShowMode = "full";
      this._mcPopupMng.openSmartPopup("quest",oParams);
   }
   function getCurrentLocation(Void)
   {
      var _loc2_ = this._mcRoot.screenMng_mc.getTop();
      return _loc2_.type + ":" + _loc2_.container.container.sId;
   }
   function getCurrentZone(Void)
   {
      return this._mcRoot.screenMng_mc.getScreenByType("zone");
   }
   function checkLocation(sLoc1, sLoc2)
   {
      if(sLoc1 == null || sLoc2 == null || sLoc1 == "" || sLoc2 == "")
      {
         return false;
      }
      var _loc1_ = sLoc1.split(":");
      var _loc2_ = sLoc2.split(":");
      if(_loc1_[0] == "*" || _loc2_[0] == "*")
      {
         return true;
      }
      if(_loc1_[0] == _loc2_[0])
      {
         if(_loc1_[1] != null && _loc2_[1] != null)
         {
            if(_loc1_[1] == "*" || _loc2_[1] == "*")
            {
               return true;
            }
            if(_loc1_[1] == _loc2_[1])
            {
               return true;
            }
            return false;
         }
         return false;
      }
      return false;
   }
   function saveStatistics(sID, sResult)
   {
      var _loc4_ = sResult != "1" ? 0 : 1;
      var _loc3_ = sResult != "4" ? 0 : 1;
      var _loc2_ = this._mcRoot.User.getStats("quest",{id:sID});
      if(_loc2_ == null)
      {
         this._mcRoot.User.addStats("quest",{id:sID,init:_loc4_,comp:_loc3_});
      }
      else
      {
         this._mcRoot.User.updateStats("quest",{id:sID,init:parseInt(_loc2_.attributes.init) + _loc4_,comp:parseInt(_loc2_.attributes.comp) + _loc3_});
      }
   }
}
