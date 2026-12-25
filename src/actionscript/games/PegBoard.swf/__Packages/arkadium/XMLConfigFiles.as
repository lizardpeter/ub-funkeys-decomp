class arkadium.XMLConfigFiles
{
   function XMLConfigFiles()
   {
   }
   function loadConfigFile(oCallerObject, oCallerFunction, sFileURL) /*: 6 5 4 3 */
   {
      this._fCallBackFunction = mx.utils.Delegate.create(oCallerObject, oCallerFunction);
      var _loc2_ = new arkadium.XMLFiles();
      _loc2_.loadFile(this, this.configFileLoaded, sFileURL);
      Trace.error("SSSSSSSSSSSS");
   }
   function configFileLoaded(xXML, bSuccess)
   {
      if(bSuccess)
      {
         this.processXMLData(xXML.firstChild);
      }
      this._fCallBackFunction.apply(null, [bSuccess]);
      false;
   }
   function processXMLData(xNode)
   {
      this._cDMgr = game.DataManager.getInstance();
      var _loc9_ = new XMLNode();
      var _loc12_ = undefined;
      var _loc13_ = undefined;
      var _loc11_ = undefined;
      var _loc6_ = undefined;
      var _loc2_ = undefined;
      var _loc10_ = undefined;
      var _loc8_ = 1000;
      _loc2_ = this._cDMgr._oDataObj;
      this._cDMgr.nNumLevels = xNode.childNodes.length;
      for(var _loc4_ = 0; _loc4_ < xNode.childNodes.length; _loc4_++)
      {
         _loc7_ = _loc4_ + 1;
         _loc6_ = "_level" + _loc7_;
         this._cDMgr._oDataObj[_loc6_] = new Object();
         _loc2_ = this._cDMgr._oDataObj[_loc6_];
         for(_loc3_ = 0; _loc3_ < xNode.childNodes[_loc4_].childNodes.length; _loc3_++)
         {
            switch(xNode.childNodes[_loc4_].childNodes[_loc3_].nodeName)
            {
               case "blueBall":
                  _loc2_.xBlueBall = new XMLNode();
                  _loc2_.xBlueBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "steelBall":
                  _loc2_.xSteelBall = new XMLNode();
                  _loc2_.xSteelBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "greenBall":
                  _loc2_.xGreenBall = new XMLNode();
                  _loc2_.xGreenBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "redBall":
                  _loc2_.xRedBall = new XMLNode();
                  _loc2_.xRedBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "pinkBall":
                  _loc2_.xPinkBall = new XMLNode();
                  _loc2_.xPinkBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "superBall":
                  _loc2_.xSuperBall = new XMLNode();
                  _loc2_.xSuperBall = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "numBalls":
                  _loc2_.xNumBalls = new XMLNode();
                  _loc2_.xNumBalls = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "Pegs":
                  _loc2_.xPegs = new XMLNode();
                  _loc2_.xPegs = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "numBalls":
                  _loc2_.xNumBalls = new XMLNode();
                  _loc2_.xNumBalls = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "powerMeter":
                  _loc2_.xPMSets = new XMLNode();
                  _loc2_.xPMSets = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "scores":
                  _loc2_.xScores = new XMLNode();
                  _loc2_.xScores = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "animation":
                  _loc2_.xAnimat = new XMLNode();
                  _loc2_.xAnimat = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
               case "backGround":
                  _loc2_.xBackGround = new XMLNode();
                  _loc2_.xBackGround = xNode.childNodes[_loc4_].childNodes[_loc3_];
                  break;
            }
         }
      }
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
