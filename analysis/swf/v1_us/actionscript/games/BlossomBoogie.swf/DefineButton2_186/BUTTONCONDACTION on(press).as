on(press){
   if(_global.myFlowerGame.lockedAndLoaded == true && _global.myFlowerGame.gameOff == false && _global.myFlowerGame.bln_end_level != true)
   {
      if(this._name == _global.myFlowerGame.str_movie_rotate)
      {
         _global.myFlowerGame.str_movie_rotate = null;
         _global.myFlowerGame.check_line();
      }
      _global.myFlowerGame.click_on_fruit(this);
   }
}
