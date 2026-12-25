function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function playAgain()
{
   initStartVars();
   restartGame();
   gotoAndStop(2);
}
g_fSetGameSize(800, 600);
endContainer.playAgain = function()
{
   initStartVars();
   restartGame();
   gotoAndStop(2);
};
