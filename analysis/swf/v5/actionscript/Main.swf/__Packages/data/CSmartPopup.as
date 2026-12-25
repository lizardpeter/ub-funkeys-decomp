class data.CSmartPopup
{
   var _sID;
   var _sURL;
   var _xData;
   function CSmartPopup(xData)
   {
      this.setData(xData);
   }
   function setData(xData)
   {
      this._xData = xData;
      this._sID = utils.xml.CXMLUtils.getAttributeAsString(this._xData,"id","");
      this._sURL = utils.xml.CXMLUtils.getAttributeAsString(this._xData,"url","");
   }
   function toString(Void)
   {
      var _loc2_ = "\n[CSmartPopupData object]";
      _loc2_ += " ID:" + String(this._sID);
      _loc2_ += " URL:" + String(this._sURL);
      return _loc2_;
   }
}
