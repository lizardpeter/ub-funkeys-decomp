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
function createPenaltyClip()
{
   intro = new Sound(this);
   intro.attachSound("intro_animation");
   intro.start();
   unloadMovie(mcPenalty);
   attachMovie("penalty", "mcPenalty", 2000);
   mcPenalty._y -= 200;
}
function loadEnd()
{
   loadMovie(endURL, endFeature);
   blnLoad = true;
}
function setup_sounds()
{
}
function initialize_level()
{
   mask.swapDepths(5500);
   level_x = num_x;
   num_rows = arr_row[num_level - 1];
   level_y = num_y - num_gap * (num_rows - 1);
   level_time_fall = arr_time_fall[num_level - 1];
   num_count = 10;
   num_fall = num_rows;
   bln_remove = true;
   num_benben_stone = random(60) + 30;
   build_mattrix();
}
function setup_level_string()
{
   if(num_level == 1)
   {
      str_level = "round one";
      str_total_score = "";
   }
   else if(num_level == 2)
   {
      str_level = "round two";
      str_total_score = "";
   }
   else if(num_level == 3)
   {
      str_level = "round three";
      str_total_score = "";
   }
   else if(num_level == 4)
   {
      str_level = "round four";
      str_total_score = "";
   }
   else if(num_level == 5)
   {
      str_level = "round five";
      str_total_score = "";
   }
   else if(num_level == 6)
   {
      str_level = "round six";
      str_total_score = "";
   }
   else
   {
      trace("game over?");
      str_level = "game over";
      bln_game_over = true;
   }
}
function start_level()
{
   pauseTime = 0;
   bln_end_level = false;
   mc_timer.gotoAndStop(1);
   str_round = num_level;
   initialize_level();
   show_guys();
}
function end_level(num_mask)
{
   trace("ENDING THE LEVEL_STARTING THE NEXT");
   remove_all();
   endingLevel = new Sound(this);
   endingLevel.attachSound("end_of_level");
   endingLevel.start();
   bln_end_level = true;
   num_level++;
   setup_level_string();
   remove_all();
}
function end_game()
{
   _parent.setScore(num_score);
   _parent.gameOver(num_score);
   trace("FINAL POINTS" + num_score);
   finalScore = num_score;
   trace("The game end?");
   myGameOver = true;
   str_level = "game over";
   bln_end = true;
   bln_game_over = true;
   mc_message._y = 180;
   mc_message.gotoAndPlay(1);
   mc_checker.gotoAndStop(1);
}
function remove_all()
{
   for(i = 0; i < matrix.length; i++)
   {
      for(n = 0; n < matrix[i].length; n++)
      {
         if(matrix[i][n] != "empty" && bln_end != true)
         {
            _global.myRevengeGame[matrix[i][n]]["new"].gotoAndPlay(14);
         }
         else
         {
            _global.myRevengeGame[matrix[i][n]]["new"].removeMovieClip();
         }
      }
   }
}
function build_mattrix()
{
   for(i = 0; i < num_cols; i++)
   {
      matrix[i] = new Array(num_rows);
   }
   startingSound = new Sound(this);
   startingSound.attachSound("first_4_rows_fall_in");
   startingSound.start();
}
function show_guys()
{
   var _loc5_ = level_x;
   var _loc4_ = level_y - 400;
   for(i = 0; i < num_cols; i++)
   {
      for(n = 0; n < num_rows; n++)
      {
         _loc3_ = arr_guys[getRandomValue(4)];
         _loc2_ = String(num_count);
         duplicateMovieClip("mc_container", _loc2_, num_count);
         _global.myRevengeGame[_loc2_]._x = _loc5_;
         _global.myRevengeGame[_loc2_]._y = _loc4_;
         _global.myRevengeGame[_loc2_].attachMovie(_loc3_, "new", 1);
         _global.myRevengeGame[_loc2_].str_value = _loc3_;
         _global.myRevengeGame[_loc2_].arr_pos = new Array(i, n);
         _global.myRevengeGame.matrix[i][n] = _loc2_;
         num_count++;
         _loc4_ += num_gap;
      }
      _loc5_ += num_gap;
      _loc4_ = level_y - 400;
   }
   mc_fall.gotoAndPlay(2);
}
function click_on_guy(movie)
{
   if(_global.myRevengeGame[movie]["new"]._currentframe == 1)
   {
      if(_global.myRevengeGame[movie].str_value == "benben")
      {
         benben = false;
         add_benben_bonus();
         _global.myRevengeGame[movie].swapDepths(10000);
         _global.myRevengeGame[movie]["new"].play();
         benben_sound.start();
         matrix[_global.myRevengeGame[movie].arr_pos[0]][_global.myRevengeGame[movie].arr_pos[1]] = "empty";
         trace("RESORT MATRIX FROM CLICK ON GUY FUNCTION");
         resort_matrix();
      }
      else
      {
         _global.myRevengeGame.myTrace.text = "Am I here?";
         select_array = new Array();
         select_array.push(movie);
         check_other(movie);
         removie_clips();
      }
   }
}
function check_other(movie)
{
   var _loc3_ = _global.myRevengeGame[movie].arr_pos[1];
   var _loc2_ = _global.myRevengeGame[movie].arr_pos[0];
   var _loc4_ = _global.myRevengeGame[movie].str_value;
   if(_global.myRevengeGame[matrix[_loc2_][_loc3_ + 1]].str_value == _loc4_ && _global.myRevengeGame[matrix[_loc2_][_loc3_ + 1]]._alpha != 50)
   {
      _global.myRevengeGame[matrix[_loc2_][_loc3_ + 1]]._alpha = 50;
      _global.myRevengeGame.select_array.push(matrix[_loc2_][_loc3_ + 1]);
      _global.myRevengeGame.check_other(matrix[_loc2_][_loc3_ + 1]);
   }
   if(_global.myRevengeGame[matrix[_loc2_][_loc3_ - 1]].str_value == _loc4_ && _global.myRevengeGame[matrix[_loc2_][_loc3_ - 1]]._alpha != 50)
   {
      _global.myRevengeGame[matrix[_loc2_][_loc3_ - 1]]._alpha = 50;
      _global.myRevengeGame.select_array.push(matrix[_loc2_][_loc3_ - 1]);
      _global.myRevengeGame.check_other(matrix[_loc2_][_loc3_ - 1]);
   }
   if(_global.myRevengeGame[matrix[_loc2_ + 1][_loc3_]].str_value == _loc4_ && _global.myRevengeGame[matrix[_loc2_ + 1][_loc3_]]._alpha != 50)
   {
      _global.myRevengeGame[matrix[_loc2_ + 1][_loc3_]]._alpha = 50;
      _global.myRevengeGame.select_array.push(matrix[_loc2_ + 1][_loc3_]);
      _global.myRevengeGame.check_other(matrix[_loc2_ + 1][_loc3_]);
   }
   if(_global.myRevengeGame[matrix[_loc2_ - 1][_loc3_]].str_value == _loc4_ && _global.myRevengeGame[matrix[_loc2_ - 1][_loc3_]]._alpha != 50)
   {
      _global.myRevengeGame.select_array.push(matrix[_loc2_ - 1][_loc3_]);
      _global.myRevengeGame[matrix[_loc2_ - 1][_loc3_]]._alpha = 50;
      _global.myRevengeGame.check_other(matrix[_loc2_ - 1][_loc3_]);
   }
}
function removie_clips()
{
   if(select_array.length > 1)
   {
      _global.myRevengeGame.myTrace.text = "yay?";
      for(i = 0; i < select_array.length; i++)
      {
         _global.myRevengeGame[select_array[i]]._alpha = 100;
         _global.myRevengeGame[select_array[i]]["new"].play();
         matrix[_global.myRevengeGame[select_array[i]].arr_pos[0]][_global.myRevengeGame[select_array[i]].arr_pos[1]] = "empty";
      }
      remove_sound.start();
      mc_remove.gotoAndPlay(1);
      trace("ADDING POINTS?");
      if(!myGameOver)
      {
         add_points(select_array.length);
      }
      clearedMaskes = new Sound(this);
      clearedMaskes.attachSound("masks_drop_after_a_match");
      clearedMaskes.start();
   }
   else
   {
      lostPoints = new Sound(this);
      lostPoints.attachSound("1000_points");
      lostPoints.start();
      mcPenalty._x = _global.myRevengeGame._xmouse;
      mcPenalty._y = _global.myRevengeGame._ymouse;
      mcPenalty.swapDepths(200);
      mcPenalty.gotoAndPlay(2);
      num_score -= 1000;
   }
}
function add_points(num)
{
   var _loc1_ = num * 50 * num;
   num_score += _loc1_;
}
function check_end_remove()
{
}
function fall_in()
{
   trace("fallingline " + num_fall);
   if(num_fall >= 0)
   {
      n = num_fall;
      for(i = 0; i < 8; i++)
      {
         _global.myRevengeGame[matrix[i][n]].str_course = get_course(level_x + i * num_gap, level_y + n * num_gap, _global.myRevengeGame[matrix[i][n]]._x, _global.myRevengeGame[matrix[i][n]]._y);
         _global.myRevengeGame[matrix[i][n]].end_x = level_x + i * num_gap;
         _global.myRevengeGame[matrix[i][n]].end_y = level_y + n * num_gap;
         _global.myRevengeGame[matrix[i][n]].bln_move = true;
         _global.myRevengeGame[matrix[i][n]].num_mult = 2;
      }
      num_fall--;
   }
}
function get_course(end_x, end_y, my_x, my_y) /*: 5 4 2 3 1 */
{
   if(my_x < end_x)
   {
      return "right";
   }
   else if(my_x > end_x)
   {
      return "left";
   }
   else if(my_y < end_y)
   {
      return "up";
   }
   else if(my_y > end_y)
   {
      return "down";
   }
}
function resort_matrix()
{
   for(i = 0; i < matrix.length; i++)
   {
      _loc1_ = new Array();
      for(n = 0; n < matrix[i].length; n++)
      {
         if(matrix[i][n] == "empty")
         {
            _loc1_.unshift(matrix[i][n]);
         }
         else
         {
            _loc1_.push(matrix[i][n]);
         }
      }
      matrix[i] = _loc1_;
      _loc1_ = null;
   }
   check_empty_line();
   check_empty_row();
   trace("REFRESHING THE MATRIX");
   refresh_matrix();
}
function check_empty_row()
{
   if(matrix[0].length > 7)
   {
      _loc2_ = 0;
      for(i = 0; i < 8; i++)
      {
         if(matrix[i][0] != "empty")
         {
            _loc2_ = 1;
         }
      }
      if(_loc2_ == 0)
      {
         for(i = 0; i < 8; i++)
         {
            matrix[i].splice(0, 1);
         }
         level_y += num_gap;
      }
      else
      {
         lostPoints = new Sound(this);
         lostPoints.attachSound("1000_points");
         lostPoints.start();
         warning_sound.start();
      }
   }
}
function check_empty_line()
{
   var _loc1_ = new Array();
   for(i = 0; i < matrix.length; i++)
   {
      if(matrix[i][matrix[i].length - 1] != "empty")
      {
         _loc1_.push(matrix[i]);
      }
   }
   for(i = 0; i < matrix.length; i++)
   {
      if(matrix[i][matrix[i].length - 1] == "empty")
      {
         if(i % 2 != 0)
         {
            _loc1_.push(matrix[i]);
         }
         else
         {
            _loc1_.unshift(matrix[i]);
         }
      }
   }
   matrix = _loc1_;
}
function refresh_matrix()
{
   for(i = 0; i < matrix.length; i++)
   {
      for(n = 0; n < matrix[i].length; n++)
      {
         if(matrix[i][n] != "empty")
         {
            _global.myRevengeGame[matrix[i][n]].str_course = get_course(level_x + i * num_gap, level_y + n * num_gap, _global.myRevengeGame[matrix[i][n]]._x, _global.myRevengeGame[matrix[i][n]]._y);
            _global.myRevengeGame[matrix[i][n]].end_x = level_x + i * num_gap;
            _global.myRevengeGame[matrix[i][n]].end_y = level_y + n * num_gap;
            _global.myRevengeGame[matrix[i][n]].arr_pos = new Array(i, n);
            _global.myRevengeGame[matrix[i][n]].bln_move = true;
            _global.myRevengeGame[matrix[i][n]].num_mult = 2;
            _global.myRevengeGame[matrix[i][n]].bln_new = false;
         }
      }
   }
   check_end_level();
}
function add_row()
{
   trace("ADDING A ROW");
   if(bln_game_over != true && bln_end_level != true)
   {
      trace("!!!!!!!!!!!!!!!starting to drop!!!!!!!!!!!!!!!");
      mc_checker.gotoAndStop(1);
      _loc6_ = level_x;
      _loc5_ = -100;
      for(i = 0; i < matrix.length; i++)
      {
         _loc4_ = arr_guys[getRandomValue(4)];
         _loc3_ = String(num_count);
         matrix[i].unshift(_loc3_);
         duplicateMovieClip("mc_container", _loc3_, num_count);
         _global.myRevengeGame[_loc3_].bln_new = true;
         _global.myRevengeGame[_loc3_]._x = _loc6_ + i * num_gap;
         _global.myRevengeGame[_loc3_]._y = _loc5_;
         _global.myRevengeGame[_loc3_].attachMovie(_loc4_, "new", 1);
         _global.myRevengeGame[_loc3_].str_value = _loc4_;
         num_count++;
      }
      mc_fon.play();
      level_y -= num_gap;
      trace("RESORT THE MATRIX FROM ADD ROW ");
      resort_matrix();
      myAddRow = new Sound(this);
      myAddRow.attachSound("thunder_new_row");
      myAddRow.start();
      drop_sound.start();
      mc_checker.play();
   }
}
function check_end_level()
{
   var _loc2_ = 0;
   var _loc3_ = 0;
   for(x = 0; x < matrix.length; x++)
   {
      for(y = 0; y < matrix[x].length; y++)
      {
         if(matrix[x][y] != "empty")
         {
            _loc3_ = 1;
            if(_global.myRevengeGame[matrix[x][y]].str_value == _global.myRevengeGame[matrix[x + 1][y]].str_value)
            {
               trace("stuck in first if statment");
               _loc2_ = 1;
               break;
            }
            if(_global.myRevengeGame[matrix[x][y]].str_value == _global.myRevengeGame[matrix[x - 1][y]].str_value)
            {
               _loc2_ = 1;
               trace("stuck in second if statment");
               break;
            }
            if(_global.myRevengeGame[matrix[x][y]].str_value == _global.myRevengeGame[matrix[x][y + 1]].str_value)
            {
               _loc2_ = 1;
               trace("stuck in third if statment");
               break;
            }
            if(_global.myRevengeGame[matrix[x][y]].str_value == _global.myRevengeGame[matrix[x][y - 1]].str_value)
            {
               _loc2_ = 1;
               trace("stuck in fourth if statment");
               break;
            }
         }
      }
   }
   if(_loc2_ == 0)
   {
      trace("RUNNING THE END LEVEL FUNCTION");
      end_level(_loc3_);
   }
}
function sound_on()
{
   drop_sound.setVolume(100);
   remove_sound.setVolume(100);
}
function sound_off()
{
   drop_sound.setVolume(0);
   remove_sound.setVolume(0);
}
function show_benben()
{
   var _loc2_ = random(8);
   my_movie = matrix[_loc2_][matrix[_loc2_].length - 1];
   old_movie = my_movie;
   old_movie_value = _global.myRevengeGame[my_movie].str_value;
   _global.myRevengeGame[my_movie].attachMovie("mc_benben", "new", 1);
   _global.myRevengeGame[my_movie].str_value = "benben";
}
function add_benben_bonus()
{
   bonusSound = new Sound(this);
   bonusSound.attachSound("bonus_points");
   bonusSound.start();
   benben_bonus = arr_benben_bonus[num_level - 1];
   num_score += benben_bonus;
}
function delete_benben()
{
   if(benben != false)
   {
      _global.myRevengeGame[old_movie].attachMovie(old_movie_value, "new", 1);
      _global.myRevengeGame[my_movie].str_value = old_movie_value;
   }
}
stop();
num_gap = 55;
num_x = 210;
num_y = 392;
num_cols = 8;
num_level = 1;
num_score = 0;
str_total_score = "";
bln_end = false;
bln_game_over = false;
arr_row = new Array(4, 5, 6, 7, 7, 8);
arr_time_fall = new Array(6, 4, 4, 3, 2, 2);
arr_guys = new Array("mc_red", "mc_green", "mc_gold", "mc_blue");
matrix = new Array(num_cols);
arr_benben_bonus = new Array(1000, 1500, 2000, 2500, 3500, 5000);
arr_benben_time = new Array(5, 5, 3, 3, 2, 2);
_parent.gameStart();
pauseBlocker._x = 1000;
pauseBlocker.swapDepths(90870);
setup_sounds();
createPenaltyClip();
