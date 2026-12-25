function loadGame(id)
{
   this.gameId = id;
   this.blnWrapped = true;
   container.loadMovie("game.swf");
   backBtn._visible = true;
   for(var i = 0; i <= 4; i++)
   {
      eval("btn" + i)._visible = false;
   }
}
function getGameId()
{
   return String(this.gameId);
}
function unloadGame()
{
   container.unloadMovie();
   for(var i = 0; i <= 4; i++)
   {
      eval("btn" + i)._visible = true;
   }
}
var gameId = null;
backBtn._visible = false;
for(var i = 0; i <= 4; i++)
{
   eval("btn" + i).tabEnabled = false;
}
backBtn.tabEnabled = false;
