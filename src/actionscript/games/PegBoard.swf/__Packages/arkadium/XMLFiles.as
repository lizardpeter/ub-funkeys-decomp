class arkadium.XMLFiles extends XML
{
   function XMLFiles()
   {
      super();
      this.ignoreWhite = true;
      this._fCallBackFunction = null;
   }
   function loadFile(oCallerObject, fCallerFunction, sFileURL) /*: 5 4 2 3 */
   {
      this._fCallBackFunction = mx.utils.Delegate.create(oCallerObject, fCallerFunction);
      Trace.info("          Error " + this._fCallBackFunction + "   " + fCallerFunction);
      this.load(sFileURL);
   }
   function onLoad(bSuccess)
   {
      this.parseXML(game.XMLString.__get__str());
      this._fCallBackFunction.apply(null, [this, true]);
   }
   function parseVarsToNewObjects(parentObject)
   {
      this.loadXMLVarsToObject(this.firstChild, parentObject);
   }
   function loadXMLVarsToObject(xValues, oSaveTo)
   {
      if(xValues.firstChild.firstChild != undefined)
      {
         if(oSaveTo["set" + xValues.nodeName + "FromXML"] == undefined)
         {
            _loc4_ = oSaveTo;
         }
         else
         {
            _loc4_ = oSaveTo["set" + xValues.nodeName + "FromXML"]();
         }
         _loc3_ = xValues.childNodes;
         for(_loc2_ = 0; _loc2_ < 100 && _loc3_[_loc2_] != undefined; _loc2_++)
         {
            if(_loc3_[_loc2_].firstChild.firstChild != undefined)
            {
               this.loadXMLVarsToObject(_loc3_[_loc2_], _loc4_);
            }
            else if(_loc3_[_loc2_].attributes.type == "Number")
            {
               _loc4_[_loc3_[_loc2_].nodeName] = Number(_loc3_[_loc2_].firstChild.nodeValue);
            }
            else if(_loc3_[_loc2_].attributes.type == "Boolean")
            {
               _loc4_[_loc3_[_loc2_].nodeName] = Boolean(Number(_loc3_[_loc2_].firstChild.nodeValue));
            }
            else if(_loc3_[_loc2_].attributes.type == "Array")
            {
               _loc4_[_loc3_[_loc2_].nodeName] = new Array();
               _loc4_[_loc3_[_loc2_].nodeName] = _loc3_[_loc2_].firstChild.nodeValue.split(",");
            }
            else
            {
               _loc4_[_loc3_[_loc2_].nodeName] = _loc3_[_loc2_].firstChild.nodeValue;
            }
         }
         if(_loc4_ != oSaveTo)
         {
            oSaveTo["_a" + xValues.nodeName].push(_loc4_);
         }
      }
   }
}
