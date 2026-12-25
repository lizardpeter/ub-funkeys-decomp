function gamePause(flag)
{
   if(flag == true)
   {
      startHold = getTimer();
      gameOff = true;
      imPaused = true;
   }
   else
   {
      mc_timer.pauseTime += getTimer() - startHold;
      gameOff = false;
      imPaused = false;
   }
}
function setup_souns()
{
   var _loc1_ = this;
   row_sound = new Sound(_loc1_);
   drop_sound = new Sound(_loc1_);
   rollOver_sound = new Sound(_loc1_);
   tileSwapSound = new Sound(_loc1_);
   tileLandSound = new Sound(_loc1_);
   clickFlower = new Sound(_loc1_);
   rollOver_sound.attachSound("rollover");
   clickFlower.attachSound("click");
   tileSwapSound.attachSound("tile_swap");
   tileLandSound.attachSound("tile_land");
   row_sound.attachSound("correct_match");
   drop_sound.attachSound("wrong_match");
}
function build_matrix()
{
   myOwnTraceThing = "Building the matrix!!!!";
   i = 0;
   while(i < 8)
   {
      matrix[i] = new Array(8);
      i++;
   }
}
function get_random_movie(my_x, my_y)
{
   var _loc1_ = getRandomValue(7);
   var _loc2_ = arr_faces[_loc1_];
   return _loc2_;
}
function show_faces()
{
   var _loc2_ = _global;
   i = 0;
   var _loc3_;
   var _loc1_;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         _loc3_ = get_random_movie(i,n);
         _loc1_ = String(num_count);
         duplicateMovieClip("mc_container",_loc1_,16384 + num_count);
         _loc2_.myFlowerGame[_loc1_]._x = num_x;
         _loc2_.myFlowerGame[_loc1_]._y = num_y;
         _loc2_.myFlowerGame[_loc1_].bln_fade_out = false;
         _loc2_.myFlowerGame[_loc1_].attachMovie(_loc3_,"new",1);
         _loc2_.myFlowerGame[_loc1_].str_value = _loc3_;
         _loc2_.myFlowerGame[_loc1_].arr_pos = new Array(i,n);
         matrix[i][n] = _loc1_;
         num_count++;
         num_y += _loc2_.spaceBetween;
         n++;
      }
      num_x += _loc2_.spaceBetween;
      num_y = -340;
      i++;
   }
   mc_fall.play();
   myOwnTraceThing = "Matrix done, should be falling!!!!";
}
function click_on_fruit(mc_fruit)
{
   var _loc1_ = mc_fruit;
   if(mc_first_movie == null)
   {
      clickFlower.start();
      _loc1_["new"].gotoAndStop(3);
      mc_first_movie = _loc1_;
   }
   else if(mc_first_movie == _loc1_)
   {
      _loc1_["new"].gotoAndStop(1);
      mc_first_movie = null;
   }
   else if(Math.abs(_loc1_.arr_pos[0] - mc_first_movie.arr_pos[0]) > 1 || Math.abs(_loc1_.arr_pos[1] - mc_first_movie.arr_pos[1]) > 1)
   {
      mc_first_movie["new"].gotoAndStop(1);
      mc_first_movie = null;
      click_on_fruit(_loc1_);
   }
   else if(Math.abs(_loc1_.arr_pos[0] - mc_first_movie.arr_pos[0]) == 1 && Math.abs(_loc1_.arr_pos[1] - mc_first_movie.arr_pos[1]) == 1)
   {
      mc_first_movie["new"].gotoAndStop(1);
      mc_first_movie = null;
      click_on_fruit(_loc1_);
   }
   else
   {
      tileSwapSound.start();
      replace_fruits(_loc1_);
   }
}
function replace_fruits(mc_fruit)
{
   var _loc1_ = mc_fruit;
   tileLandSound.start();
   var _loc2_ = mc_first_movie.arr_pos;
   mc_first_movie.end_x = _loc1_._x;
   mc_first_movie.end_y = _loc1_._y;
   matrix[_loc1_.arr_pos[0]][_loc1_.arr_pos[1]] = mc_first_movie._name;
   matrix[mc_first_movie.arr_pos[0]][mc_first_movie.arr_pos[1]] = _loc1_._name;
   mc_first_movie.arr_pos = _loc1_.arr_pos;
   _loc1_.end_x = mc_first_movie._x;
   _loc1_.end_y = mc_first_movie._y;
   _loc1_.arr_pos = _loc2_;
   _loc1_.str_course = get_course(mc_first_movie._x,mc_first_movie._y,_loc1_._x,_loc1_._y);
   mc_first_movie.str_course = get_course(_loc1_._x,_loc1_._y,mc_first_movie._x,mc_first_movie._y);
   _loc1_.bln_move = true;
   mc_first_movie.bln_move = true;
   mc_first_movie["new"].gotoAndStop(1);
   mc_first_movie = null;
   bln_replace = true;
}
function get_course(end_x, end_y, my_x, my_y)
{
   if(my_x < end_x)
   {
      return "right";
   }
   if(my_x > end_x)
   {
      return "left";
   }
   if(my_y < end_y)
   {
      return "up";
   }
   if(my_y > end_y)
   {
      return "down";
   }
}
function check_line()
{
   var _loc1_ = _global;
   if(num_level != 6)
   {
      arr_to_delete = new Array();
      i = 0;
      while(i < 8)
      {
         n = 0;
         while(n < 8)
         {
            if(_loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i + 1][n]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i + 2][n]].str_value)
            {
               num_delete_x = _loc1_.myFlowerGame[matrix[i][n]]._x;
               num_delete_y = _loc1_.myFlowerGame[matrix[i][n]]._y;
               t = 0;
               while(t < 3)
               {
                  if(check_array_to_delete(matrix[i + t][n]) == 0)
                  {
                     arr_to_delete.push(matrix[i + t][n]);
                  }
                  t++;
               }
            }
            if(_loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i][n + 1]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i][n + 2]].str_value)
            {
               num_delete_x = _loc1_.myFlowerGame[matrix[i][n]]._x;
               num_delete_y = _loc1_.myFlowerGame[matrix[i][n]]._y;
               t = 0;
               while(t < 3)
               {
                  if(check_array_to_delete(matrix[i][n + t]) == 0)
                  {
                     arr_to_delete.push(matrix[i][n + t]);
                  }
                  t++;
               }
            }
            n++;
         }
         i++;
      }
   }
   add_points(arr_to_delete.length);
   delete_fruits();
}
function check_four_lines()
{
   var _loc1_ = _global;
   arr_to_delete = new Array();
   i = 0;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         if(_loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i + 1][n]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i + 2][n]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i + 3][n]].str_value)
         {
            num_delete_x = _loc1_.myFlowerGame[matrix[i][n]]._x;
            num_delete_y = _loc1_.myFlowerGame[matrix[i][n]]._y;
            t = 0;
            while(t < 4)
            {
               if(check_array_to_delete(matrix[i + t][n]) == 0)
               {
                  arr_to_delete.push(matrix[i + t][n]);
               }
               t++;
            }
         }
         if(_loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i][n + 1]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i][n + 2]].str_value && _loc1_.myFlowerGame[matrix[i][n]].str_value == _loc1_.myFlowerGame[matrix[i][n + 3]].str_value)
         {
            num_delete_x = _loc1_.myFlowerGame[matrix[i][n]]._x;
            num_delete_y = _loc1_.myFlowerGame[matrix[i][n]]._y;
            t = 0;
            while(t < 4)
            {
               if(check_array_to_delete(matrix[i][n + t]) == 0)
               {
                  arr_to_delete.push(matrix[i][n + t]);
               }
               t++;
            }
         }
         n++;
      }
      i++;
   }
}
function check_array_to_delete(my_movie)
{
   var _loc2_ = my_movie;
   var _loc1_ = 0;
   m = 0;
   while(m < arr_to_delete.length)
   {
      if(arr_to_delete[m] == _loc2_)
      {
         _loc1_ = 1;
         break;
      }
      m++;
   }
   return _loc1_;
}
function delete_fruits()
{
   var _loc1_ = _global;
   i = 0;
   while(i < arr_to_delete.length)
   {
      matrix[_loc1_.myFlowerGame[arr_to_delete[i]].arr_pos[0]][_loc1_.myFlowerGame[arr_to_delete[i]].arr_pos[1]] = "empty";
      removeMovieClip(arr_to_delete[i]);
      i++;
   }
   if(arr_to_delete.length > 0)
   {
      row_sound.start();
   }
   resort_matrix();
}
function add_points(num_fruits)
{
   var _loc1_ = num_fruits;
   if(_loc1_ == 3)
   {
      num_points += 20;
      show_points(20);
   }
   else if(_loc1_ == 4)
   {
      num_points += 50;
      show_points(50);
   }
   else if(_loc1_ == 5)
   {
      num_points += 100;
      show_points(100);
   }
   else if(_loc1_ == 6)
   {
      num_points += 150;
      show_points(150);
   }
   else if(_loc1_ == 7)
   {
      num_points += 200;
      show_points(200);
   }
   else if(_loc1_ == 8)
   {
      num_points += 250;
      show_points(250);
   }
   else if(_loc1_ == 9)
   {
      num_points += 300;
      show_points(300);
   }
   else if(_loc1_ == 10)
   {
      num_points += 350;
      show_points(350);
   }
   else if(_loc1_ == 0 && bln_replace == true)
   {
      num_points -= 20;
      num_delete_x = _global.myFlowerGame._xmouse;
      num_delete_y = _global.myFlowerGame._ymouse - 20;
      show_points(-20);
   }
   bln_replace = false;
}
function check_end_move()
{
   var _loc2_ = _global;
   var _loc1_ = false;
   i = 0;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         if(_loc2_.myFlowerGame[matrix[i][n]].bln_move == true)
         {
            _loc1_ = true;
            break;
         }
         n++;
      }
      i++;
   }
   if(_loc1_ != true)
   {
      check_line();
   }
}
function resort_matrix()
{
   i = 0;
   var _loc1_;
   while(i < 8)
   {
      _loc1_ = new Array();
      n = 0;
      while(n < 8)
      {
         if(matrix[i][n] == "empty")
         {
            _loc1_.unshift(matrix[i][n]);
         }
         else
         {
            _loc1_.push(matrix[i][n]);
         }
         n++;
      }
      matrix[i] = _loc1_;
      _loc1_ = null;
      i++;
   }
   add_new_fruits();
}
function refresh_matrix()
{
   var _loc1_ = _global;
   i = 0;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         if(matrix[i][n] != "empty")
         {
            _loc1_.myFlowerGame[matrix[i][n]].str_course = get_course(_loc1_.startX + i * _loc1_.spaceBetween,_loc1_.startY + n * _loc1_.spaceBetween,_loc1_.myFlowerGame[matrix[i][n]]._x,_loc1_.myFlowerGame[matrix[i][n]]._y);
            _loc1_.myFlowerGame[matrix[i][n]].end_x = _loc1_.startX + i * _loc1_.spaceBetween;
            _loc1_.myFlowerGame[matrix[i][n]].end_y = _loc1_.startY + n * _loc1_.spaceBetween;
            _loc1_.myFlowerGame[matrix[i][n]].arr_pos = new Array(i,n);
            if(_loc1_.myFlowerGame[matrix[i][n]]._x != _loc1_.startX + i * _loc1_.spaceBetween || _loc1_.myFlowerGame[matrix[i][n]]._y != _loc1_.startY + n * _loc1_.spaceBetween)
            {
               _loc1_.myFlowerGame[matrix[i][n]].bln_move = true;
            }
         }
         n++;
      }
      i++;
   }
}
function add_new_fruits()
{
   var _loc2_ = _global;
   num_count++;
   i = 0;
   var _loc3_;
   var _loc1_;
   while(i < 8)
   {
      var f = 1;
      n = 7;
      while(n >= 0)
      {
         if(matrix[i][n] == "empty")
         {
            var m = 1;
            _loc3_ = arr_faces[getRandomValue(7)];
            _loc1_ = String(num_count);
            duplicateMovieClip("mc_container",_loc1_,16384 + num_count);
            _loc2_.myFlowerGame[_loc1_]._x = _loc2_.startX + i * _loc2_.spaceBetween;
            _loc2_.myFlowerGame[_loc1_]._y = _loc2_.startY - _loc2_.spaceBetween * f;
            _loc2_.myFlowerGame[_loc1_].attachMovie(_loc3_,"new",1);
            _loc2_.myFlowerGame[_loc1_].str_value = _loc3_;
            _loc2_.myFlowerGame[_loc1_].arr_pos = new Array(i,n);
            matrix[i][n] = _loc1_;
            num_count++;
            f++;
         }
         n--;
      }
      i++;
   }
   if(m == 1)
   {
      drop_sound.start();
   }
   refresh_matrix();
   endLevel();
}
function rotate_fruit()
{
   str_movie_rotate = matrix[rotate_i][rotate_n];
   var _loc1_ = arr_faces[getRandomValue(7)];
   _global.myFlowerGame[matrix[rotate_i][rotate_n]].attachMovie(_loc1_,"new",1);
   _global.myFlowerGame[matrix[rotate_i][rotate_n]].str_value = _loc1_;
}
function end_level()
{
   if(num_level == 3)
   {
      bul_game_over = true;
      var str_message = "GAME OVER";
      gameOverBlocker._x = 0;
      _parent.setScore(num_points);
      _parent.gameOver(num_points);
      var str_message2 = "Final Score " + String(num_points);
      mcReplay._y = 415;
      return undefined;
   }
   num_level++;
   if(num_level == 3)
   {
      var str_message = 3;
      var str_message2 = "Match any 4 treasures to score points. Last round, good luck!";
   }
   else
   {
      var str_message = 2;
      var str_message2 = "Match any 3 treasures to score points. Watch out for rotating pieces!";
   }
   fade_out_all();
   nope;
   mc_message.swapDepths(50000);
   mc_message.gotoAndPlay(2);
}
function start_level()
{
   myOwnTraceThing = "setuplevel";
   _global.myFlowerGame.vine.gotoAndStop(1);
   remove_all_clips();
   bln_end_level = false;
   num_x = _global.startX;
   num_y = -340;
   num_fall = 7;
   show_faces();
}
function start_game()
{
   var _loc1_ = 1;
   var _loc2_ = "Match any 3 treasures to score points. Match 4 or more to earn bonus points.";
   mc_message.str_message = _loc1_;
   mc_message.str_message2 = _loc2_;
   mc_message.gotoAndPlay(2);
   myOwnTraceThing = "starting the game";
}
function start_sounds()
{
}
function stop_sounds()
{
}
function remove_all_clips()
{
   var _loc1_ = _global;
   i = 0;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         _loc1_.myFlowerGame[matrix[i][n]].removeMovieClip();
         n++;
      }
      i++;
   }
}
function fade_out_all()
{
   var _loc1_ = _global;
   i = 0;
   while(i < 8)
   {
      n = 0;
      while(n < 8)
      {
         _loc1_.myFlowerGame[matrix[i][n]].bln_fade_out = true;
         n++;
      }
      i++;
   }
}
function fall_in()
{
   var _loc1_ = _global;
   if(num_fall >= 0)
   {
      n = num_fall;
      i = 0;
      while(i < 8)
      {
         _loc1_.myFlowerGame[matrix[i][n]].str_course = get_course(_loc1_.startX + i * _loc1_.spaceBetween,_loc1_.startY + n * _loc1_.spaceBetween,_loc1_.myFlowerGame[matrix[i][n]]._x,_loc1_.myFlowerGame[matrix[i][n]]._y);
         _loc1_.myFlowerGame[matrix[i][n]].end_x = _loc1_.startX + i * _loc1_.spaceBetween;
         _loc1_.myFlowerGame[matrix[i][n]].end_y = _loc1_.startY + n * _loc1_.spaceBetween;
         _loc1_.myFlowerGame[matrix[i][n]].bln_move = true;
         i++;
      }
      num_fall--;
      drop_sound.start();
   }
}
function show_points(num)
{
   var _loc1_ = _global;
   duplicateMovieClip("mc_container1",String(num_count),16384 + (num_count + 10));
   _loc1_.myFlowerGame[String(num_count)].attachMovie("mc_points","new",1);
   _loc1_.myFlowerGame[String(num_count)]._x = num_delete_x;
   _loc1_.myFlowerGame[String(num_count)]._y = num_delete_y;
   _loc1_.myFlowerGame[String(num_count)].points = num;
   num_count++;
}
function Replay()
{
   num_level = 1;
   num_points = 0;
   mc_first_movie = null;
   bln_end_level = true;
   bul_game_over = false;
   num_fall = 7;
}
myOwnTraceThing = "Got HERE";
arr_faces = new Array("mc_ananas","mc_apple","mc_banana","mc_orange","mc_peach","mc_pear","mc_plum");
matrix = new Array(8);
arr_to_delete = new Array();
num_count = 10;
setX = 290;
setY = 110;
_global.startX = 265;
_global.startY = 85;
num_x = _global.startX;
num_y = 400;
_global.spaceBetween = 60;
num_level = 1;
mc_first_movie = null;
bln_end_level = true;
bul_game_over = false;
num_fall = 7;
setup_souns();
build_matrix();
start_game();
stop();
