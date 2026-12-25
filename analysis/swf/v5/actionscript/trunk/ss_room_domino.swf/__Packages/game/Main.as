class game.Main extends arkadium.Main
{
   var root;
   function Main()
   {
      super();
   }
   function onInitialize(mcStage)
   {
      super.onInitialize(mcStage,true);
      mcStage._parent.loaded();
      mcStage._parent.ready();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.root.toolBar_mc._visible = false;
      this.initMusic(mcStage);
      var _loc5_ = 4;
      mcStage.createEmptyMovieClip("soundLib",1);
      var _loc3_ = 1;
      while(_loc3_ <= _loc5_)
      {
         mcStage.soundLib.createEmptyMovieClip("holder_" + _loc3_,_loc3_);
         mcStage["sound_" + _loc3_] = new Sound(mcStage.soundLib["holder_" + _loc3_]);
         _loc3_ = _loc3_ + 1;
      }
      mcStage.sound_1.attachSound("dominos_falling");
      mcStage.sound_2.attachSound("music");
      mcStage.stg_mcGamePanel.onInitialize(mcStage);
   }
   function initMusic(mcStage)
   {
      var _loc2_ = mcStage.attachMovie("music_mc","music_mc",2364532);
      var _loc3_ = this.root.User._DataMng.getMusicData("ssl");
      _loc2_.init(_loc3_.url);
      _loc2_.startMusic();
      _loc2_.setVolume(this.root.User.getMusicVolume());
      CLogger.trace("domino :: music_mc " + _loc2_);
      CLogger.trace("domino :: this.root " + this.root);
   }
}
