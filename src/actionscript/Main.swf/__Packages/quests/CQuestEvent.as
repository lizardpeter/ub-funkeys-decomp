class quests.CQuestEvent
{
   function CQuestEvent(oMng, oQuest, xData) /*: 5 3 4 2 */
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
         return;
      }
      this._sName = String(this._xData.attributes.name).toLowerCase();
      this._sTime = this._xData.attributes.time == null ? null : String(this._xData.attributes.time).toLowerCase();
      this._sLocation = this._xData.attributes.loc == null ? null : String(this._xData.attributes.loc).toLowerCase();
      this._sID = this._xData.attributes.id;
      this._oTime = new Object();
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
