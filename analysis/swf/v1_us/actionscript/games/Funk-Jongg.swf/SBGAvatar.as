SBGAvatar = function()
{
   this.init();
};
SBGAvatar.prototype = new MovieClip();
SBGAvatar.prototype.init = function()
{
   var _loc1_ = this;
   _loc1_.strPlayerName = "PlayerName";
   _loc1_.numPlayerId = 0;
   _loc1_.strAvatarURL = "";
   _loc1_.strSide = "left";
   _loc1_.numAvatarWidth = 80;
   _loc1_.numAvatarHeight = 81;
   _loc1_.numScore = 0;
   _loc1_.nameTextFormat = new TextFormat();
   _loc1_.nameTextFormat = _loc1_.txtName.getTextFormat();
   _loc1_.setPlayerName(_loc1_.strPlayerName);
};
SBGAvatar.prototype.loadAvatar = function(a_url)
{
   var _loc1_ = this;
   _loc1_.strAvatarURL = a_url;
   loadMovie(_loc1_.strAvatarURL,_loc1_.mcAvatar);
};
SBGAvatar.prototype.setLeft = function()
{
   var _loc1_ = this;
   if(_loc1_.strSide != "left")
   {
      _loc1_.mcAvatar._height = 81;
      _loc1_.mcAvatar._xscale = 100;
      _loc1_.mcAvatar._x = (- _loc1_.mcAvatar._width) / 2;
   }
   _loc1_.strSide = "left";
};
SBGAvatar.prototype.setRight = function()
{
   var _loc1_ = this;
   if(_loc1_.strSide != "right")
   {
      _loc1_.mcAvatar._height = 81;
      _loc1_.mcAvatar._xscale = -100;
      _loc1_.mcAvatar._x = _loc1_.mcAvatar._width / 2;
   }
   _loc1_.strSide = "right";
};
SBGAvatar.prototype.onLoadAvatar = function(a_avatar)
{
   var _loc1_ = this;
   if(a_avatar.getBytesLoaded() == a_avatar.getBytesTotal())
   {
      if(_loc1_.strSide == "left")
      {
         _loc1_.setLeft();
      }
      else if(_loc1_.strSide == "right")
      {
         _loc1_.setRight();
      }
   }
};
SBGAvatar.prototype.setPlayerName = function(a_name)
{
   var _loc1_ = this;
   _loc1_.strPlayerName = a_name;
   _loc1_.txtName.text = _loc1_.strPlayerName;
};
SBGAvatar.prototype.getPlayerName = function()
{
   return this.strPlayerName;
};
SBGAvatar.prototype.setPlayerId = function(a_id)
{
   this.numPlayerId = a_id;
};
SBGAvatar.prototype.getPlayerId = function()
{
   return this.numPlayerId;
};
SBGAvatar.prototype.setScore = function(a_newScore)
{
   this.numScore = parseInt(a_newScore);
   this.showScore();
};
SBGAvatar.prototype.getScore = function()
{
   return this.numScore;
};
SBGAvatar.prototype.changeScore = function(a_delta)
{
   this.numScore += parseInt(a_delta);
   this.showScore();
};
SBGAvatar.prototype.showScore = function()
{
   this.mcScore.txtScore.text = String(this.numScore);
};
SBGAvatar.prototype.setNameTextFormat = function(a_newTextFormat)
{
   var _loc1_ = this;
   _loc1_.nameTextFormat = a_newTextFormat;
   _loc1_.txtName.setTextFormat(_loc1_.nameTextFormat);
};
SBGAvatar.prototype.getNameTextFormat = function()
{
   return this.nameTextFormat;
};
Object.registerClass("SBGAvatar",SBGAvatar);
