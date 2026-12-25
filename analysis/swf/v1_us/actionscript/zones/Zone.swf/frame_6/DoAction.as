if(_global.IS_DEBUG != undefined && _global.IS_DEBUG == true)
{
   var xmlDebug = new XML();
   xmlDebug.onLoad = function()
   {
      xmlData = this.firstChild;
   };
   if(this.sId != undefined)
   {
      if(CStaticStorage.getData("PATH_XML") == null || CStaticStorage.getData("PATH_XML") == "")
      {
         xmlDebug.load("data/system/" + this.sId + ".xml");
      }
      else
      {
         xmlDebug.load(CStaticStorage.getData("PATH_XML").toString() + this.sId + ".xml");
      }
   }
}
