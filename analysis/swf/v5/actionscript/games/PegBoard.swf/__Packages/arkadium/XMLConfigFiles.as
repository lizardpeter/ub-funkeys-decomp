class arkadium.XMLConfigFiles
{
   var _cDMgr;
   var _fCallBackFunction;
   function XMLConfigFiles()
   {
   }
   function loadConfigFile(oCallerObject, oCallerFunction, sFileURL)
   {
      this._fCallBackFunction = mx.utils.Delegate.create(oCallerObject,oCallerFunction);
      var _loc2_ = new arkadium.XMLFiles();
      _loc2_.loadFile(this,this.configFileLoaded,sFileURL);
      Trace.error("SSSSSSSSSSSS");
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
      this._cDMgr = game.DataManager.getInstance();
      var _loc9_ = new XMLNode();
      var _loc12_;
      var _loc13_;
      var _loc11_;
      var _loc6_;
      var _loc2_;
      var _loc10_;
      var _loc8_ = 1000;
      _loc2_ = this._cDMgr._oDataObj;
      this._cDMgr.nNumLevels = xNode.childNodes.length;
      var _loc4_ = 0;
      var _loc7_;
      var _loc3_;
      while(_loc4_ < xNode.childNodes.length)
      {
         _loc7_ = _loc4_ + 1;
         _loc6_ = "_level" + _loc7_;
         this._cDMgr._oDataObj[_loc6_] = new Object();
         _loc2_ = this._cDMgr._oDataObj[_loc6_];
         _loc3_ = 0;
         while(_loc3_ < xNode.childNodes[_loc4_].childNodes.length)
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
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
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
