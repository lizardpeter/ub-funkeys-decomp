class mummy_3d_match.common.XMLConfigFile
{
   var _fCallBackFunction;
   function XMLConfigFile()
   {
   }
   function loadConfigFile(oCallerObject, oCallerFunction, sFileURL)
   {
      this._fCallBackFunction = mx.utils.Delegate.create(oCallerObject,oCallerFunction);
      var _loc2_ = new mummy_3d_match.common.XMLFile();
      _loc2_.loadFile(this,this.configFileLoaded,sFileURL);
   }
   function configFileLoaded(xXML, bSuccess)
   {
      if(bSuccess)
      {
         this.processXMLData(xXML.firstChild);
      }
      this._fCallBackFunction.apply(null,[bSuccess]);
      false;
   }
   function processXMLData(xNode)
   {
      var _loc2_;
      if(xNode.nodeType == 3)
      {
         this.saveElementData(xNode);
      }
      else if(xNode.nodeType == 1)
      {
         _loc2_ = 0;
         while(_loc2_ < xNode.childNodes.length)
         {
            this.processXMLData(xNode.childNodes[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function saveElementData(xNode)
   {
      this[xNode.parentNode.nodeName] = new String(xNode.nodeValue);
      _level0[xNode.parentNode.nodeName] = new String(xNode.nodeValue);
   }
   function getData(sVariableName)
   {
      return String(this[sVariableName]);
   }
   function setData(sName, varValue)
   {
      this[sName] = varValue;
   }
}
