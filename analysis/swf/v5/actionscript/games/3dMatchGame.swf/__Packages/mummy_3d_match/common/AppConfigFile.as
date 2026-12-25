class mummy_3d_match.common.AppConfigFile
{
   var _cConfigFile_txt;
   var _cConfigFile_xml;
   var _cMainRoot;
   var _oConfigFile_flv;
   var _sConfigFileType;
   function AppConfigFile(cMainRoot)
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
      if(this._sConfigFileType == "xml")
      {
         this._cConfigFile_xml = new mummy_3d_match.common.XMLConfigFile();
         this._cConfigFile_xml.loadConfigFile(oCallerObject,fCallerFunction,sFileURL);
      }
      else if(this._sConfigFileType == "txt")
      {
         this._cConfigFile_txt = new mummy_3d_match.common.TXTConfigFile();
         this._cConfigFile_txt.loadConfigFile(oCallerObject,fCallerFunction,sFileURL);
      }
   }
   function testAndHandleDecryption()
   {
      if(this.getData("params") != undefined)
      {
         if(this._sConfigFileType != "flv")
         {
            if(this._sConfigFileType == "xml")
            {
               this._cMainRoot._cEncryptionManager.decryptParams(this._cConfigFile_xml,this.getData("params"));
            }
            else if(this._sConfigFileType == "txt")
            {
               this._cMainRoot._cEncryptionManager.decryptParams(this._cConfigFile_txt,this.getData("params"));
            }
         }
      }
   }
   function getData(sVariableName)
   {
      if(this._sConfigFileType == "flv")
      {
         return this._oConfigFile_flv.getData(sVariableName);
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
         this._oConfigFile_flv.setData(varName_str,varValue);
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
