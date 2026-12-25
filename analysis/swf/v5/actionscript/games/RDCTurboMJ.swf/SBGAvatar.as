SBGAvatar = function()
{
   this.init();
};
SBGAvatar.prototype = new MovieClip();
SBGAvatar.prototype.init = function()
{
   this.strPlayerName = "PlayerName";
   this.numPlayerId = 0;
   this.strAvatarURL = "";
   this.strSide = "left";
   this.numAvatarWidth = 80;
   this.numAvatarHeight = 81;
   this.numScore = 0;
   this.nameTextFormat = new TextFormat();
   this.nameTextFormat = this.txtName.getTextFormat();
   this.setPlayerName(this.strPlayerName);
};
SBGAvatar.prototype.loadAvatar = function(a_url)
{
   this.strAvatarURL = a_url;
   loadMovie(this.strAvatarURL,this.mcAvatar);
};
SBGAvatar.prototype.setLeft = function()
{
   if(this.strSide != "left")
   {
      this.mcAvatar._xscale = 100;
      this.mcAvatar._x = (- this.mcAvatar._width) / 2;
   }
   this.strSide = "left";
};
SBGAvatar.prototype.setRight = function()
{
   if(this.strSide != "right")
   {
      this.mcAvatar._xscale = -100;
      this.mcAvatar._x = this.mcAvatar._width / 2;
   }
   this.strSide = "right";
};
SBGAvatar.prototype.onLoadAvatar = function(a_avatar)
{
   if(a_avatar.getBytesLoaded() == a_avatar.getBytesTotal())
   {
      if(this.strSide == "left")
      {
         this.setLeft();
      }
      else if(this.strSide == "right")
      {
         this.setRight();
      }
   }
};
SBGAvatar.prototype.setPlayerName = function(a_name)
{
   this.strPlayerName = a_name;
   this.txtName.text = this.strPlayerName;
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
   if(this._name == "mcAvatar1")
   {
      cGamePlugin.numUserScore = this.numScore;
      singleServer.numPlayerScore = this.numScore;
   }
   else
   {
      cGamePlugin.numOpponentScore = this.numScore;
      singleServer.numOpponentScore = this.numScore;
      CLogger.trace("opponent score " + singleServer.numOpponentScore);
      trace(singleServer.numOpponentScore);
   }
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
   if(singleServer.isPlayerMove == true)
   {
      singleServer.numPlayerScore = this.numScore;
   }
   if(singleServer.isPlayerMove == false)
   {
      singleServer.numOpponentScore = this.numScore;
   }
   this.mcScore.txtScore.text = String(this.numScore);
};
SBGAvatar.prototype.setNameTextFormat = function(a_newTextFormat)
{
   this.nameTextFormat = a_newTextFormat;
   this.txtName.setTextFormat(this.nameTextFormat);
};
SBGAvatar.prototype.getNameTextFormat = function()
{
   return this.nameTextFormat;
};
Object.registerClass("SBGAvatar",SBGAvatar);
