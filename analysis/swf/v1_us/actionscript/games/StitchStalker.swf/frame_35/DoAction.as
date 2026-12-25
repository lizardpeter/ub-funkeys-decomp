stop();
text_XML = new XML();
text_XML.ignoreWhite = true;
text_XML.load(xmlName);
text_XML.onLoad = function(success)
{
   if(success)
   {
      loadPuzzleValues();
      _root.gotoAndStop("game");
   }
};
