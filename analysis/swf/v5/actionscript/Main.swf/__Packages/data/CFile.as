class data.CFile
{
   var _sAuto;
   var _sID;
   var _sURL;
   var _xData;
   function CFile(xData)
   {
      this._xData = xData;
      this._sID = this._xData.attributes.id;
      this._sURL = this._xData.attributes.url;
      this._sAuto = this._xData.attributes.l;
   }
}
