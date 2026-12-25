trace("level: " + _parent.level);
if(levelText == undefined)
{
   levelText = "level";
}
if(_parent.level == undefined)
{
   _parent.level = 1;
}
textLevel.levelCleared = levelText + " " + _parent.level;
trace("textfeild: " + textLevel.levelCleared);
_parent.blnGameOn = false;
