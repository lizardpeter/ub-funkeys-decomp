function getRandomValue(max)
{
   Result = random(max);
   return Result;
}
function resizeThisTextField(dtField, nXMax, nYMax, nFontMin)
{
   var _loc1_ = dtField.getTextFormat();
   trace("resize" + dtField.textWidth);
   while(dtField.textWidth > nXMax && _loc1_.size > nFontMin)
   {
      _loc1_.size = _loc1_.size - 1;
      dtField.setTextFormat(_loc1_);
   }
}
_parent.gameStart();
if(_parent == undefined)
{
   gotoAndStop(2);
   remove_all();
}
gameTotalTime = 90;
txtVar = _parent.getMessage("score");
if(txtVar == undefined)
{
   txtVar = "SCORE";
}
resizeThisTextField(myTextField,50,34,6);
