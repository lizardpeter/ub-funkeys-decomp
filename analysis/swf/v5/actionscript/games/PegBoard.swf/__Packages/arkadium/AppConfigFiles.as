class arkadium.AppConfigFiles
{
   var _cConfigFile_txt;
   var _cConfigFile_xml;
   var _cMainRoot;
   var _oConfigFile_flv;
   var _sConfigFileType;
   function AppConfigFiles(cMainRoot)
   {
      this._cMainRoot = cMainRoot;
   }
   function setConfigDataFlv(pConfigDataObject)
   {
      this._sConfigFileType = "flv";
      this._oConfigFile_flv = pConfigDataObject;
      this.testAndHandleDecryption(this._oConfigFile_flv);
   }
   function loadConfigFile(oCallerObject, fCallerFunction, sFileURL)
   {
      this._sConfigFileType = sFileURL.slice(sFileURL.length - 3,sFileURL.length);
      this._cConfigFile_xml = new arkadium.XMLConfigFiles();
      this._cConfigFile_xml.loadConfigFile(oCallerObject,fCallerFunction,sFileURL);
      Trace.info("_cConfigFile_xml " + this._cConfigFile_xml.loadConfigFile);
   }
   function testAndHandleDecryption()
   {
   }
   function getData(sVariableName)
   {
      if(this._sConfigFileType == "flv")
      {
         return this._oConfigFile_flv[sVariableName];
      }
      if(this._sConfigFileType == "xml")
      {
         return this._cConfigFile_xml.getData(sVariableName);
      }
      if(this._sConfigFileType == "txt")
      {
         return this._cConfigFile_txt.getData(sVariableName);
      }
   }
   function setData(varName_str, varValue)
   {
      if(this._sConfigFileType == "flv")
      {
         this._oConfigFile_flv[varName_str] = varValue;
      }
      else if(this._sConfigFileType == "xml")
      {
         this._cConfigFile_xml.setData(varName_str,varValue);
      }
      else if(this._sConfigFileType == "txt")
      {
         this._cConfigFile_txt.setData(varName_str,varValue);
      }
   }
}
