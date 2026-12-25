class data.CZone extends data.CDataObject
{
   var _xData;
   var id;
   var nSeries;
   var sAcronym;
   var sName;
   var setAccess;
   function CZone(dataMng, xData)
   {
      super(dataMng);
      this.id = "";
      this.sName = "";
      this.sAcronym = "";
      this.nSeries = 1;
      this.setData(xData);
   }
   function setData(xData)
   {
      this._xData = xData;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(this._xData,"id",this.id);
      this.sName = utils.xml.CXMLUtils.getAttributeAsString(this._xData,"name",this.sName).toUpperCase();
      this.sAcronym = utils.xml.CXMLUtils.getAttributeAsString(this._xData,"acr",this.sAcronym).toUpperCase();
      this.nSeries = Number(utils.xml.CXMLUtils.getAttributeAsString(this._xData,"series",String(this.nSeries)));
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this._xData,"access",true);
      if(_loc2_ != null)
      {
         this.setAccess(_loc2_);
      }
   }
}
