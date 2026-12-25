function loadGame(id)
{
   this.gameId = id;
   this.blnWrapped = true;
   container.loadMovie("game.swf");
   backBtn._visible = true;
   var i = 0;
   while(i <= 4)
   {
      eval("btn" + i)._visible = false;
      i++;
   }
}
function getGameId()
{
   return String(this.gameId);
}
function unloadGame()
{
   container.unloadMovie();
   var i = 0;
   while(i <= 4)
   {
      eval("btn" + i)._visible = true;
      i++;
   }
}
var gameId = null;
backBtn._visible = false;
var i = 0;
while(i <= 4)
{
   eval("btn" + i).tabEnabled = false;
   i++;
}
backBtn.tabEnabled = false;
