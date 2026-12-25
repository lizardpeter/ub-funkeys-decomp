class mummy_3d_match.common.TXTConfigFile
{
   var _cTXTFile;
   var _fnCallBackFunction;
   function TXTConfigFile()
   {
   }
   function loadConfigFile(oCallerObject, fnCallerFunction, sFileURL)
   {
      this._cTXTFile = new LoadVars();
      this._fnCallBackFunction = mx.utils.Delegate.create(oCallerObject,fnCallerFunction);
      this._cTXTFile.onLoad = mx.utils.Delegate.create(this,this.configFileLoaded);
      this._cTXTFile.load(sFileURL);
   }
   function configFileLoaded(bSuccess)
   {
      this._fnCallBackFunction.apply(null,[bSuccess]);
   }
   function getData(sVariableName)
   {
      if(this._cTXTFile[sVariableName] == undefined)
      {
         return this[sVariableName];
      }
      return this._cTXTFile[sVariableName];
   }
   function setData(sVarName, oVarValue)
   {
      this._cTXTFile[sVarName] = oVarValue;
   }
}
