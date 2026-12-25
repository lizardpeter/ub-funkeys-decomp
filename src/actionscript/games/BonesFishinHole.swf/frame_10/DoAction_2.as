function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function playAgain()
{
   Game.ROOT.gotoAndStop("intro");
   trace("tryplayagain");
}
g_fSetGameSize(640, 480);
endContainer.playAgain = function()
{
   Game.ROOT.gotoAndStop("intro");
   trace("tryplayagain");
};
