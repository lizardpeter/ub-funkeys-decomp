class quests.CQuestEvent
{
   var _QMng;
   var _Quest;
   var _nTime;
   var _nTimeTotal;
   var _oTime;
   var _sID;
   var _sLocation;
   var _sName;
   var _sTime;
   var _xData;
   function CQuestEvent(oMng, oQuest, xData)
   {
      this._QMng = oMng;
      this._Quest = oQuest;
      this._xData = xData;
      this.init();
   }
   function getData(Void)
   {
      return this._xData;
   }
   function init(Void)
   {
      if(this._xData == null)
      {
         return undefined;
      }
      this._sName = String(this._xData.attributes.name).toLowerCase();
      this._sTime = this._xData.attributes.time != null ? String(this._xData.attributes.time).toLowerCase() : null;
      this._sLocation = this._xData.attributes.loc != null ? String(this._xData.attributes.loc).toLowerCase() : null;
      this._sID = this._xData.attributes.id;
      this._oTime = new Object();
      var _loc2_;
      if(this._sTime != null)
      {
         _loc2_ = this._sTime.split(":");
         this._oTime.sType = _loc2_[0];
         this._oTime.aValues = _loc2_[1].split(",");
         if(this._sName == "time" && _loc2_[0] == "minutes")
         {
            this._nTime = 0;
            this._nTimeTotal = parseInt(_loc2_[1]);
         }
      }
   }
}
