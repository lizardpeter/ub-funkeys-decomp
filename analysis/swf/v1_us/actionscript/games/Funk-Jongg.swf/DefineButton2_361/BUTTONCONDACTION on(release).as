on(release){
   trace(_parent.msgIsUp);
   if(!alreadyHitIt and !_parent.msgIsUp)
   {
      trace("resetting the new button");
      btnDealNew._alpha = 26;
      newTile = new Sound(this);
      newTile.attachSound("deal_new_tile_set");
      newTile.start();
      _parent.sndClick.start();
      fDealNewTileset();
      alreadyHitIt = true;
   }
   else
   {
      _parent.gamePause(false);
   }
}
