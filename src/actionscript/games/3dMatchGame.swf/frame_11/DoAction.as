function gamePause(_bFlag)
{
   mummy_3d_match.game.Main.getInstance()._cDataManager.pauseGame(_bFlag);
}
_parent.gameStart(true);
var _cMain;
mummy_3d_match.game.Main.getInstance().onInitialize(this);
var globalSound = new Sound(this);
