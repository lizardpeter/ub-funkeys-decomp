onClipEvent(enterFrame){
   if(_global.myFlowerGame.gameOff != true)
   {
      if(this._alpha > 0 && this.bln_fade_out == true)
      {
         this._alpha -= 5;
      }
      if(this.bln_move == true)
      {
         if(this.str_course == "left")
         {
            if(this._x < this.end_x)
            {
               this.bln_move = false;
               this._x = this.end_x;
               _global.myFlowerGame.check_end_move();
            }
            else
            {
               this._x -= 14.1;
            }
         }
         else if(this.str_course == "right")
         {
            if(this._x > this.end_x)
            {
               this.bln_move = false;
               this._x = this.end_x;
               _global.myFlowerGame.check_end_move();
            }
            else
            {
               this._x += 14.1;
            }
         }
         else if(this.str_course == "up")
         {
            if(this._y > this.end_y)
            {
               this.bln_move = false;
               this._y = this.end_y;
               _global.myFlowerGame.check_end_move();
            }
            else
            {
               this._y += 14.1;
            }
         }
         else if(this.str_course == "down")
         {
            if(this._y < this.end_y)
            {
               this.bln_move = false;
               this._y = this.end_y;
               _global.myFlowerGame.check_end_move();
            }
            else
            {
               this._y -= 14.1;
            }
         }
      }
   }
}
