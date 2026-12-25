class grid.CXML extends grid.CBase
{
   static var CONST_ON_XML_LOAD_COMPLETE = "onXMLLoadComplete";
   function CXML()
   {
      super();
      trace("CXML()");
      grid.CXML.levels = new Array();
      grid.CXML.levelPoints = new Array();
      grid.CXML.levelBonusPoints = new Array();
      grid.CXML.timeLimitLevel = new Array();
      grid.CXML.xmlForRadica();
   }
   static function getLevelsCount()
   {
      return grid.CXML.levels.length;
   }
   static function parseXml(gameXML)
   {
      var _loc5_ = gameXML.firstChild.childNodes[0].firstChild.attributes.minutes * 60 + Number(gameXML.firstChild.childNodes[0].firstChild.attributes.seconds);
      grid.CXML.timeLimitLevel.push(Number(gameXML.firstChild.childNodes[0].firstChild.attributes.easyTimeLevel));
      grid.CXML.timeLimitLevel.push(Number(gameXML.firstChild.childNodes[0].firstChild.attributes.mediumTimeLevel));
      grid.CXML.timeLimitLevel.push(Number(gameXML.firstChild.childNodes[0].firstChild.attributes.hardTimeLevel));
      var _loc2_ = gameXML.firstChild.childNodes[1].childNodes;
      for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         grid.CXML.levelPoints.push(<XMLNode>(_loc2_[_loc1_]).attributes.levelPoints);
         grid.CXML.levelBonusPoints.push(<XMLNode>(_loc2_[_loc1_]).attributes.levelBonusPoints);
         _loc3_ = new Object();
         _loc3_.level = <XMLNode>(_loc2_[_loc1_]).childNodes;
         grid.CXML.levels.push(_loc3_);
      }
   }
   static function getLevelPointsById(id)
   {
      trace("~~id=" + id);
      trace("~~levels.length-1=" + grid.CXML.levels.length - 1);
      trace("~~levelPoints[id]=" + grid.CXML.levelPoints[id]);
      if(id > grid.CXML.levels.length - 1)
      {
         id = grid.CXML.levels.length - 1;
      }
      if(grid.CXML.levelPoints[id] == undefined)
      {
         return 300;
      }
      return Number(grid.CXML.levelPoints[id]);
   }
   static function getLevelBonusPointsById(id)
   {
      if(id > grid.CXML.levels.length - 1)
      {
         id = grid.CXML.levels.length - 1;
      }
      if(grid.CXML.levelBonusPoints[id] == undefined)
      {
         return 5;
      }
      return Number(grid.CXML.levelBonusPoints[id]);
   }
   static function getTimeLimit(difficulty)
   {
      trace("!!!getTimeLimit " + Number(grid.CXML.timeLimitLevel[difficulty]));
      return Number(grid.CXML.timeLimitLevel[difficulty]);
   }
   static function getLevelById(id)
   {
      return grid.CXML.levels[id];
   }
   static function xmlForRadica()
   {
      var _loc1_ = new XML("<main><game><time easyTimeLevel='90' mediumTimeLevel='90' hardTimeLevel='90'/></game><levels><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='2' y='4' name='hBlock2d'/><rect x='2' y='5' name='hBlock2d'/><rect x='4' y='5' name='hBlock2d'/><rect x='0' y='4' name='vBlock2d'/><rect x='1' y='4' name='vBlock2d'/><rect x='4' y='1' name='vBlock2d'/><rect x='5' y='1' name='vBlock2d'/><rect x='4' y='3' name='vBlock2d'/><rect x='5' y='3' name='vBlock2d'/><rect x='2' y='1' name='vBigBlock2d'/><rect x='3' y='1' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='4' y='0' name='hBlock2d'/><rect x='3' y='5' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='3' y='1' name='vBlock2d'/><rect x='2' y='4' name='vBlock2d'/><rect x='4' y='2' name='vBigBlock2d'/><rect x='0' y='3' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='1' y='3' name='hBlock2d'/><rect x='2' y='4' name='hBlock2d'/><rect x='3' y='5' name='hBlock2d'/><rect x='1' y='0' name='vBlock2d'/><rect x='0' y='4' name='vBlock2d'/><rect x='5' y='2' name='vBlock2d'/><rect x='5' y='4' name='vBlock2d'/><rect x='2' y='0' name='vBigBlock2d'/><rect x='3' y='1' name='vBigBlock2d'/><rect x='4' y='2' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='1' y='0' name='vBlock2d'/><rect x='2' y='0' name='vBigBlock2d'/><rect x='3' y='0' name='vBigBlock2d'/><rect x='4' y='0' name='hBlock2d'/><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='0' y='3' name='vBigBlock2d'/><rect x='1' y='3' name='vBigBlock2d'/><rect x='5' y='1' name='vBlock2d'/><rect x='5' y='4' name='vBlock2d'/><rect x='4' y='4' name='vBlock2d'/><rect x='2' y='3' name='hBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='1' y='3' name='hBlock2d'/><rect x='2' y='5' name='hBlock2d'/><rect x='1' y='4' name='vBlock2d'/><rect x='3' y='2' name='vBigBlock2d'/><rect x='5' y='3' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='0' name='hBlock2d'/><rect x='2' y='0' name='hBlock2d'/><rect x='5' y='0' name='vBigBlock2d'/><rect x='0' y='1' name='hBigBlock2d'/><rect x='4' y='1' name='vBlock2d'/><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='2' y='2' name='vBlock2d'/><rect x='3' y='2' name='vBigBlock2d'/><rect x='1' y='3' name='vBigBlock2d'/><rect x='2' y='4' name='vBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='0' name='vBigBlock2d'/><rect x='3' y='0' name='vBigBlock2d'/><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='2' y='3' name='vBlock2d'/><rect x='3' y='3' name='hBigBlock2d'/><rect x='2' y='5' name='hBigBlock2d'/><rect x='5' y='4' name='vBlock2d'/></level><level width='6' height='6' exit='2' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='1' y='0' name='vBlock2d'/><rect x='2' y='0' name='hBlock2d'/><rect x='4' y='0' name='hBlock2d'/><rect x='2' y='1' name='vBlock2d'/><rect x='3' y='1' name='vBlock2d'/><rect x='4' y='1' name='vBlock2d'/><rect x='5' y='1' name='vBlock2d'/><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='0' y='3' name='vBlock2d'/><rect x='1' y='3' name='vBlock2d'/><rect x='2' y='3' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='2' y='2' name='mainBlock2d' main='1'/><rect x='1' y='0' name='hBlock2d'/><rect x='3' y='0' name='hBlock2d'/><rect x='0' y='1' name='hBlock2d'/><rect x='2' y='1' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='1' y='5' name='hBlock2d'/><rect x='3' y='5' name='hBlock2d'/><rect x='2' y='3' name='vBlock2d'/><rect x='3' y='3' name='vBlock2d'/><rect x='0' y='2' name='vBigBlock2d'/><rect x='1' y='2' name='vBigBlock2d'/><rect x='4' y='1' name='vBigBlock2d'/><rect x='5' y='1' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='0' y='0' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='0' y='1' name='vBigBlock2d'/><rect x='3' y='0' name='vBigBlock2d'/><rect x='1' y='3' name='hBigBlock2d'/><rect x='3' y='5' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='1' y='0' name='hBlock2d'/><rect x='4' y='0' name='hBlock2d'/><rect x='4' y='1' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='3' y='2' name='vBlock2d'/><rect x='4' y='2' name='vBlock2d'/><rect x='5' y='2' name='vBlock2d'/><rect x='0' y='4' name='vBlock2d'/><rect x='0' y='3' name='hBigBlock2d'/><rect x='1' y='4' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='2' y='2' name='mainBlock2d' main='1'/><rect x='3' y='0' name='hBlock2d'/><rect x='2' y='3' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='1' y='2' name='vBlock2d'/><rect x='4' y='1' name='vBlock2d'/><rect x='4' y='3' name='vBlock2d'/>rect x='1' y='4' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='1' y='2' name='mainBlock2d' main='1'/>\t\t<rect x='0' y='3' name='hBlock2d'/><rect x='2' y='3' name='hBlock2d'/><rect x='0' y='5' name='hBlock2d'/><rect x='2' y='5' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='3' y='1' name='vBlock2d'/><rect x='0' y='0' name='vBigBlock2d'/><rect x='5' y='3' name='vBigBlock2d'/><rect x='3' y='0' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='1' y='0' name='hBlock2d'/><rect x='3' y='0' name='hBlock2d'/><rect x='1' y='5' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='1' y='3' name='vBlock2d'/><rect x='2' y='3' name='vBlock2d'/><rect x='4' y='2' name='vBlock2d'/><rect x='3' y='2' name='vBigBlock2d'/><rect x='5' y='1' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='2' levelPoints='100' levelBonusPoints='15'><rect x='3' y='2' name='mainBlock2d' main='1'/><rect x='0' y='0' name='hBlock2d'/><rect x='2' y='0' name='hBlock2d'/><rect x='3' y='3' name='hBlock2d'/><rect x='1' y='5' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='4' y='5' name='hBlock2d'/><rect x='4' y='0' name='vBlock2d'/><rect x='2' y='1' name='vBlock2d'/><rect x='1' y='2' name='vBlock2d'/><rect x='3' y='4' name='vBlock2d'/><rect x='0' y='3' name='vBigBlock2d'/><rect x='5' y='1' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='3' levelPoints='100' levelBonusPoints='15'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='0' y='1' name='hBlock2d'/><rect x='4' y='0' name='hBlock2d'/><rect x='0' y='0' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='4' y='5' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='4' y='2' name='vBlock2d'/><rect x='1' y='4' name='vBlock2d'/><rect x='3' y='4' name='vBlock2d'/><rect x='0' y='2' name='vBigBlock2d'/><rect x='5' y='1' name='vBigBlock2d'/><rect x='1' y='3' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='3' levelPoints='100' levelBonusPoints='15'><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='0' y='0' name='hBlock2d'/><rect x='4' y='0' name='hBlock2d'/><rect x='1' y='3' name='hBlock2d'/><rect x='3' y='3' name='hBlock2d'/><rect x='0' y='5' name='hBlock2d'/><rect x='0' y='3' name='vBlock2d'/><rect x='3' y='0' name='vBlock2d'/><rect x='3' y='4' name='vBlock2d'/><rect x='2' y='0' name='vBigBlock2d'/><rect x='5' y='3' name='vBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='3' levelPoints='100' levelBonusPoints='15'><rect x='2' y='2' name='mainBlock2d' main='1'/><rect x='4' y='0' name='hBlock2d'/><rect x='2' y='1' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='0' y='5' name='hBlock2d'/><rect x='1' y='1' name='vBlock2d'/><rect x='3' y='3' name='vBlock2d'/><rect x='2' y='4' name='vBlock2d'/><rect x='0' y='0' name='vBigBlock2d'/><rect x='5' y='1' name='vBigBlock2d'/><rect x='1' y='0' name='hBigBlock2d'/><rect x='0' y='3' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='4' levelPoints='100' levelBonusPoints='20'><rect x='1' y='2' name='mainBlock2d' main='1'/><rect x='0' y='0' name='hBlock2d'/><rect x='0' y='4' name='hBlock2d'/><rect x='4' y='1' name='hBlock2d'/><rect x='3' y='3' name='hBlock2d'/><rect x='0' y='2' name='vBlock2d'/><rect x='3' y='1' name='vBlock2d'/><rect x='2' y='3' name='vBigBlock2d'/><rect x='5' y='2' name='vBigBlock2d'/><rect x='3' y='0' name='hBigBlock2d'/><rect x='3' y='5' name='hBigBlock2d'/></level><level width='6' height='6' exit='2' difficulty='4' levelPoints='100' levelBonusPoints='20'><rect x='0' y='2' name='mainBlock2d' main='1'/><rect x='0' y='3' name='hBlock2d'/><rect x='3' y='3' name='hBlock2d'/><rect x='2' y='4' name='hBlock2d'/><rect x='2' y='5' name='hBlock2d'/><rect x='2' y='0' name='vBlock2d'/><rect x='2' y='2' name='vBlock2d'/><rect x='3' y='1' name='vBlock2d'/><rect x='0' y='4' name='vBlock2d'/><rect x='1' y='4' name='vBlock2d'/><rect x='5' y='2' name='vBigBlock2d'/><rect x='3' y='0' name='hBigBlock2d'/></level><level width='7' height='7' exit='3' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='3' name='mainBlock2d' main='1'/><rect x='2' y='0' name='hBlock2d'/><rect x='5' y='0' name='hBlock2d'/><rect x='3' y='6' name='hBlock2d'/><rect x='5' y='6' name='hBlock2d'/><rect x='1' y='0' name='vBlock2d'/><rect x='4' y='0' name='vBlock2d'/><rect x='5' y='3' name='vBlock2d'/><rect x='2' y='1' name='vBigBlock2d'/><rect x='3' y='1' name='vBigBlock2d'/><rect x='2' y='4' name='vBigBlock2d'/><rect x='6' y='3' name='vBigBlock2d'/></level><level width='7' height='7' exit='3' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='2' y='3' name='mainBlock2d' main='1'/><rect x='0' y='0' name='hBlock2d'/><rect x='5' y='2' name='hBlock2d'/><rect x='4' y='4' name='hBlock2d'/><rect x='1' y='5' name='vBlock2d'/><rect x='4' y='0' name='vBlock2d'/><rect x='4' y='2' name='vBlock2d'/><rect x='6' y='3' name='vBlock2d'/><rect x='6' y='5' name='vBlock2d'/><rect x='1' y='1' name='vBigBlock2d'/><rect x='3' y='4' name='vBigBlock2d'/><rect x='0' y='4' name='vBigBlock2d'/></level><level width='7' height='7' exit='3' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='1' y='3' name='mainBlock2d' main='1'/><rect x='4' y='4' name='hBlock2d'/><rect x='5' y='6' name='hBlock2d'/><rect x='0' y='5' name='hBlock2d'/><rect x='0' y='6' name='hBlock2d'/><rect x='0' y='0' name='vBlock2d'/><rect x='4' y='1' name='vBlock2d'/><rect x='3' y='5' name='vBlock2d'/><rect x='5' y='2' name='vBlock2d'/><rect x='4' y='5' name='vBlock2d'/><rect x='0' y='2' name='vBigBlock2d'/><rect x='3' y='2' name='vBigBlock2d'/><rect x='6' y='1' name='vBigBlock2d'/><rect x='1' y='1' name='hBigBlock2d'/><rect x='4'y='0'name='hBigBlock2d'/></level><level width='7' height='7' exit='3' difficulty='1' levelPoints='100' levelBonusPoints='5'><rect x='0' y='3' name='mainBlock2d' main='1'/><rect x='3' y='0' name='hBlock2d'/><rect x='5' y='0' name='hBlock2d'/><rect x='2' y='1' name='hBlock2d'/><rect x='1' y='5' name='hBlock2d'/><rect x='5' y='6' name='hBlock2d'/><rect x='0' y='0' name='vBlock2d'/><rect x='1' y='0' name='vBlock2d'/><rect x='0' y='5' name='vBlock2d'/><rect x='2' y='2' name='vBigBlock2d'/><rect x='3' y='2' name='vBigBlock2d'/><rect x='4' y='2' name='vBigBlock2d'/><rect x='5' y='2' name='vBigBlock2d'/><rect x='6' y='2' name='vBigBlock2d'/><rect x='1' y='6' name='hBigBlock2d'/></level></levels></main>");
      _loc1_.ignoreWhite = true;
      grid.CXML.parseXml(_loc1_);
   }
}
