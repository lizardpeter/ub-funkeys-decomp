class quests.CQuest
{
   var _QMng;
   var _bActive;
   var _bAutoInit;
   var _bCheckAnswer;
   var _sAnswer;
   var _sAnswerRestrict;
   var _sAssign;
   var _sComplete;
   var _sFail;
   var _sID;
   var _sName;
   var _sReminder;
   var _sShowMode;
   var _sState;
   var _sType;
   var _sURL;
   var _xData;
   function CQuest(oMng, xData)
   {
      this._QMng = oMng;
      this._xData = xData;
      this._sID = this._xData.attributes.id;
      this._sType = this._xData.attributes.type;
      this._sShowMode = "full";
      if(this._QMng.getQuestByID(this._sID) == null)
      {
         this._bActive = false;
         this._sState = "0";
         this._QMng.addQuest(this);
         this._bAutoInit = Boolean(Number(this._xData.attributes.init));
         if(this._bAutoInit)
         {
            this.init();
         }
      }
   }
   function init(Void)
   {
      if(this._xData == null)
      {
         return undefined;
      }
      this._bActive = false;
      this._sState = "0";
      this._bCheckAnswer = false;
      var _loc5_ = this._xData.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc0_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this._xData.childNodes[_loc2_];
         _loc4_ = _loc3_.nodeName.toLowerCase();
         if((_loc0_ = _loc4_) === "resources")
         {
            this.setResources(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.runIt(utils.xml.CXMLUtils.findChildByName(this._xData,"show",true));
   }
   function setResources(xData)
   {
      var _loc5_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         switch(_loc4_)
         {
            case "name":
               this._sName = String(_loc2_.firstChild.nodeValue).toUpperCase();
               break;
            case "url":
               this._sURL = _loc2_.firstChild.nodeValue;
               break;
            case "assign":
               this._sAssign = String(_loc2_.firstChild.nodeValue).toUpperCase();
               break;
            case "reminder":
               this._sReminder = String(_loc2_.firstChild.nodeValue).toUpperCase();
               break;
            case "fail":
               this._sFail = String(_loc2_.firstChild.nodeValue).toUpperCase();
               break;
            case "complete":
               this._sComplete = String(_loc2_.firstChild.nodeValue).toUpperCase();
               break;
            case "answer":
               this._sAnswer = String(_loc2_.attributes.value).toUpperCase();
               this._sAnswerRestrict = _loc2_.attributes.restrict;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function onDestroy(Void)
   {
      this._QMng.removeEventsByQuestID(this._sID);
   }
   function startQuest(Void)
   {
      this._bActive = true;
      this._sState = "1";
      this._QMng._mcRoot.User.setQuest(this._sID,this._sState);
      this._QMng.removeEventsByQuestID(this._sID);
      this.runIt(utils.xml.CXMLUtils.findChildByName(this._xData,"accept",true));
   }
   function declineQuest(Void)
   {
      this.runIt(utils.xml.CXMLUtils.findChildByName(this._xData,"decline",true));
   }
   function failQuest(Void)
   {
      this._bActive = false;
      this._sState = "3";
      this._QMng._mcRoot.User.setQuest(this._sID,this._sState);
      this._QMng.removeEventsByQuestID(this._sID);
   }
   function completeQuest(Void)
   {
      this._bActive = false;
      this._sState = "4";
      this._QMng._mcRoot.User.setQuest(this._sID,this._sState);
      this._QMng.removeEventsByQuestID(this._sID);
   }
   function runIt(xData)
   {
      var _loc6_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         switch(_loc4_)
         {
            case "event":
               _loc5_ = new quests.CQuestEvent(this._QMng,this,_loc2_);
               this._QMng.addEvent(_loc5_);
               break;
            case "action":
               this._QMng.checkAction(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
}
