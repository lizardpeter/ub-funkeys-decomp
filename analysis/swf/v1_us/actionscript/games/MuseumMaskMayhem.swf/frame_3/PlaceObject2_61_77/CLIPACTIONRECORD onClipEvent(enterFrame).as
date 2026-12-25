onClipEvent(enterFrame){
   if(this.bln_move == true && _parent.gameOff != true)
   {
      if(this.str_course == "left")
      {
         if(this._x < this.end_x)
         {
            this.bln_move = false;
            this._x = this.end_x;
            _global.myRevengeGame.check_end_move();
         }
         else
         {
            this._x -= 12.1 * this.num_mult;
         }
      }
      else if(this.str_course == "right")
      {
         if(this._x > this.end_x)
         {
            this.bln_move = false;
            this._x = this.end_x;
            _global.myRevengeGame.check_end_move();
         }
         else
         {
            this._x += 12.1 * this.num_mult;
         }
      }
      else if(this.str_course == "up")
      {
         if(this._y > this.end_y)
         {
            this.bln_move = false;
            this._y = this.end_y;
            _global.myRevengeGame.check_end_move();
            if(this._y < -30)
            {
               _global.myRevengeGame.end_game();
            }
         }
         else
         {
            this._y += 12.1 * this.num_mult;
         }
      }
      else if(this.str_course == "down")
      {
         if(this._y < this.end_y)
         {
            this.bln_move = false;
            this._y = this.end_y;
            _global.myRevengeGame.check_end_move();
         }
         else
         {
            this._y -= 12.1 * this.num_mult;
         }
      }
   }
   else if(this.bln_new != true)
   {
      if(this._x != this.end_x || this.y != this.end_y)
      {
         this.str_course = _global.myRevengeGame.get_course(this.end_x,this.end_y,this._x,this._y);
         this.bln_move = true;
      }
   }
}
