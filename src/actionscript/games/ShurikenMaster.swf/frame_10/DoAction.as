function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function playAgain()
{
   gotoAndStop("select");
}
g_fSetGameSize(800, 600);
endContainer.playAgain = function()
{
   gotoAndStop("select");
};
