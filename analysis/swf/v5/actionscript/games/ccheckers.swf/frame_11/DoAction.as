function gamePause(bPaused)
{
   ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard.pauseGame(bPaused);
}
function clickOnPlayAgain()
{
   ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW").showWaitingForOpponent();
}
ChineseCheckers.Main.getInstance().onInitialize(this);
var globalSound = new Sound(this);
