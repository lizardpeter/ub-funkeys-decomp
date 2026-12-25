class controls.popup.distractions.CSphinsPopUpWindow extends MovieClip
{
   function CSphinsPopUpWindow()
   {
      super();
      this._visible = false;
      this.isStart_bln = false;
      this.selectAnswer_bln = false;
      this.bWon = false;
      _global.setTimeout(this, "init", 100);
   }
   function init(Void)
   {
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.popupMng_mc = this.root.popupMng_mc;
      this.root.Comm.loadData("system", "sphinx");
      this.ok_btn.onRelease = utils.delegate.DelegateX.create(this, this.onOkBtnClick);
      this.setDefTextFormat(this.time_txt);
      this.time_txt.text = "0:00";
      this.endMessage_str = "";
      this.attachMovie("soundfx_mc", "showQuestion_sfx", this.getNextHighestDepth()).init("sphinx_show_question");
      this.attachMovie("soundfx_mc", "clickAnswer_sfx", this.getNextHighestDepth()).init("sphinx_answer_click");
      this.attachMovie("soundfx_mc", "rightAnswer_sfx", this.getNextHighestDepth()).init("sphinx_right");
      this.attachMovie("soundfx_mc", "wrongAnswer_sfx", this.getNextHighestDepth()).init("sphinx_wrong");
   }
   function getQuestionObject(__node, __id) /*: 9 3 8 */
   {
      var _loc4_ = __id == null ? __node.attributes.id : __id;
      var _loc1_ = __node.attributes.txt;
      var _loc2_ = utils.xml.CXMLUtils.findChildrenByName(__node, "answer", true);
      return {id: _loc4_, q: _loc1_, a: _loc2_};
   }
   function showQuestion(Void)
   {
      if(this.endMessage_str != "")
      {
         this.time_txt.text = "";
         this.setCenterMes(utils.xml.CXMLUtils.findChildByName(this.data_xml, this.endMessage_str, true).attributes.txt.toUpperCase());
         this.answer_mc.poz_mc.removeMovieClip();
         this.gotoAndPlay(2);
         _global.setTimeout(this, "onCloseClick", 5000);
         return;
      }
      this.showQuestion_sfx.playSound(1);
      this.time_txt.text = "0:" + this.questionsTime_num.toString();
      this.currentTime_num = this.questionsTime_num;
      this.selectAnswer_bln = false;
      this.setCenterMes(this.questions_arr[this.currentQuestions_num].q.toUpperCase());
      var _loc8_ = this.answer_mc.createEmptyMovieClip("poz_mc", 1);
      var _loc10_ = this.questions_arr[this.currentQuestions_num].a;
      var _loc12_ = 0;
      var _loc9_ = 0;
      for(var _loc4_ = 0; _loc4_ < _loc10_.length; _loc4_++)
      {
         _loc11_ = _loc4_ * (_loc4_ - 1 < 0 ? 0 : _loc8_[(_loc4_ - 1).toString() + "_txt"]._height);
         _loc3_ = _loc8_.createTextField(_loc4_.toString() + "_txt", ++_loc12_, 0, _loc11_, 460, 32);
         _loc3_.autoSize = "right";
         _loc3_.selectable = false;
         _loc3_.text = _loc10_[_loc4_].attributes.txt.toUpperCase();
         _loc3_.textColor = 9596467;
         this.setDefTextFormat(_loc3_, true);
         _loc5_ = _loc3_.getTextFormat();
         for(_loc6_ = _loc5_.size; _loc6_ >= 8; _loc6_--)
         {
            if(_loc3_.textWidth > _loc3_._width - 4 || _loc3_.textWidth > 440)
            {
               _loc5_.size--;
               _loc3_.setTextFormat(_loc5_);
            }
            else
            {
               break;
            }
         }
         _loc7_ = _loc8_.createClassObject(mx.controls.RadioButton, _loc4_.toString() + "_answ_rb", ++_loc12_);
         _loc7_.__set__groupName("a");
         _loc7_.addEventListener("click", mx.utils.Delegate.create(this, this.onSelectAnswer));
         _loc7_._x = _loc3_._x + _loc3_._width + 10;
         _loc7_._y = _loc3_._y + _loc3_._height - _loc3_.textHeight + (_loc3_.textHeight / 2 - 16);
         _loc9_ = _loc3_._width > _loc9_ ? _loc3_._width : _loc9_;
         if(_loc10_[_loc4_].attributes.right == 1)
         {
            this.currentAnswerRight_num = _loc4_;
         }
      }
      var _loc13_ = _loc9_ + 45;
      _loc8_._x = 247.5 - _loc13_ / 2 - (460 - _loc9_);
      _loc8_._y = 55 - (_loc8_._y + _loc8_._height) / 2;
      this.gotoAndPlay(2);
   }
   function setCenterMes(__str)
   {
      if(this.question_mc.mes_txt == null)
      {
         _loc2_ = this.question_mc.createTextField("mes_txt", 1, 10, 10, 450, 100);
         this.setDefTextFormat(_loc2_, true);
         _loc2_.textColor = 16777215;
         _loc2_.multiline = true;
         _loc2_.wordWrap = true;
      }
      _loc2_ = this.question_mc.mes_txt;
      _loc2_.text = __str;
      _loc2_._y = 73 - _loc2_.textHeight / 2;
   }
   function startTimer(Void)
   {
      if(this.endMessage_str != "")
      {
         if(this.endMessage_str == "end")
         {
            this.root.User.changeBalance(100);
         }
         return;
      }
      this.timeInterval_num = _global.setTimeout(this, "delSeconds", 500);
   }
   function delSeconds(Void)
   {
      if(this.currentTime_num == 0)
      {
         this.endGame("timeout");
      }
      else
      {
         this.currentTime_num--;
         this.time_txt.text = "0:" + (this.currentTime_num < 10 ? "0" + this.currentTime_num.toString() : this.currentTime_num);
         this.timeInterval_num = _global.setTimeout(this, "delSeconds", 1000);
      }
   }
   function onSelectAnswer(__obj)
   {
      this.selectAnswer_bln = true;
      this.clickAnswer_sfx.playSound(1);
   }
   function onOkBtnClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      if(this.endMessage_str != "")
      {
         this.onCloseClick();
         return;
      }
      if(!this.selectAnswer_bln)
      {
         this._parent._parent._parent.openPopup("small", "PLEASE SELECT ANSWER!", 5);
         return;
      }
      _global.clearTimeout(this.timeInterval_num);
      this.timeInterval_num = null;
      if(!this.getAnswer())
      {
         if(this.currentQuestions_num == 0)
         {
            this.onCloseClick();
         }
         else
         {
            this.wrongAnswer_sfx.playSound(1);
            this.bWon = false;
            this.endGame("wrong");
         }
         return;
      }
      if(this.currentQuestions_num == this.questions_arr.length - 1)
      {
         this.bWon = true;
         this.endGame("end");
      }
      if(this.currentQuestions_num == 0)
      {
         this.root.User.changeBalance(-10);
         this.root.User.setDistraction("sphinx");
      }
      if(this.currentQuestions_num != 0)
      {
         this.rightAnswer_sfx.playSound(1);
      }
      this.currentQuestions_num += 1;
      this.play();
   }
   function endGame(__type)
   {
      _global.clearTimeout(this.timeInterval_num);
      this.timeInterval_num = null;
      this.endMessage_str = __type;
      this.play();
   }
   function setData(__xml)
   {
      this.data_xml = __xml;
      this.questionsCnt_num = this.data_xml.attributes.cnt;
      this.questionsTime_num = parseInt(this.data_xml.attributes.time);
      this.currentQuestions_num = 0;
      this.questions_arr = new Array();
      this.questions_arr.push(this.getQuestionObject(utils.xml.CXMLUtils.findChildByName(this.data_xml, "start", true), 0));
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.data_xml, "questions", true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_, "question", true);
      for(var _loc2_ = 0; _loc2_ < this.questionsCnt_num; _loc2_++)
      {
         _loc3_ = random(_loc4_.length);
         this.questions_arr.push(this.getQuestionObject(_loc4_[_loc3_]));
         _loc4_.splice(_loc3_, 1);
      }
      this.questions_arr.sort("id", Array.NUMERIC);
      if(this.isStart_bln)
      {
         this._parent.play();
      }
   }
   function startGame(__mc, __zone_mc)
   {
      this.zone_mc = __zone_mc;
      this.zoneSphinxEyes_mc = __mc;
      if(this.data_xml != null)
      {
         this._parent.play();
      }
      else
      {
         this.isStart_bln = true;
      }
   }
   function onCloseClick(Void)
   {
      if(this.currentQuestions_num > 0)
      {
         this.root.User.addDistractionStats("sphinx", this.bWon);
      }
      this.zone_mc.henchmanContinueHunting();
      this.zoneSphinxEyes_mc.gotoAndStop(1);
      _global.setTimeout(this._parent._parent._parent, "closePopup", 100, this._parent._parent);
   }
   function setDefTextFormat(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_i";
      _loc1_.size = 19;
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
   }
   function getAnswer(Void)
   {
      var _loc3_ = this.questions_arr[this.currentQuestions_num].a;
      var _loc4_ = _loc3_.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(this.answer_mc.poz_mc[_loc2_.toString() + "_answ_rb"].selected && _loc3_[_loc2_].attributes.right == "1")
         {
            return true;
         }
      }
      return false;
   }
}
