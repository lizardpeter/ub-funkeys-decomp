function cutNames(tf)
{
   if(tf.textWidth > tf._width - 10)
   {
      tf.text += "...";
      _loc3_ = tf.textWidth;
      for(_loc2_ = _loc3_; _loc2_ >= tf._width; _loc2_--)
      {
         if(tf.textWidth > tf._width - 10)
         {
            tf.text = tf.text.substring(tf.text.length - 4, 0) + "...";
         }
         else
         {
            break;
         }
      }
   }
}
stop();
musicLoop.stop();
musicLoop.start(0, 999);
init();
if(_nGameMode == 0)
{
   mcWaitingForOpponent._visible = false;
}
if(!_bFirstGame && _nGameMode == 1)
{
   mcWaitingForOpponent._visible = false;
}
heroFace._visible = false;
enemyFace._visible = false;
enemyMc._visible = false;
tfOpponentName._visible = false;
tfHeroName._visible = false;
if(_nGameMode == 1)
{
   loadEnemy();
}
tfOpponentName.text = this._parent.getOpponentName();
cutNames(tfOpponentName);
tfHeroName.text = _sUserName;
cutNames(tfHeroName);
