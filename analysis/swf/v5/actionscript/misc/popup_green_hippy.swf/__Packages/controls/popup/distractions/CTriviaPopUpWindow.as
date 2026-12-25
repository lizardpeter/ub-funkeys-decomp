class controls.popup.distractions.CTriviaPopUpWindow extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _parent;
   var _sfxClick;
   var _visible;
   var answer_mc;
   var attachMovie;
   var bWon;
   var clickAnswer_sfx;
   var close_btn;
   var coins_sfx;
   var currentAnswerRight_num;
   var currentQuestions_num;
   var currentTime_num;
   var data_xml;
   var endMessage_str;
   var gameCost_num;
   var getNextHighestDepth;
   var gotoAndPlay;
   var isStart_bln;
   var ok_btn;
   var open_sfx;
   var play;
   var priseCnt_num;
   var question_mc;
   var questionsCnt_num;
   var questionsTime_num;
   var questions_arr;
   var rightAnswer_sfx;
   var selectAnswer_bln;
   var showQuestion_sfx;
   var timeInterval_num;
   var time_txt;
   var type_str;
   var wrongAnswer_sfx;
   var zoneDistraction_mc;
   var zone_mc;
   function CTriviaPopUpWindow()
   {
      super();
      this._visible = false;
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.type_str = this._oParams.type_str;
      this.zoneDistraction_mc = this._oParams.dis_mc;
      this.zone_mc = this._oParams.zone_mc;
      this.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this.isStart_bln = false;
      this.selectAnswer_bln = false;
      this.bWon = false;
      this._mcRoot.Comm.loadData("system",this.type_str);
      this.setDefaultFont(this.time_txt);
      this.time_txt.text = "0:00";
      this.endMessage_str = "";
      if(this.type_str == "hippy")
      {
         this.attachMovie("soundfx_mc","open_sfx",this.getNextHighestDepth()).init("open_snd",false);
         this.attachMovie("soundfx_mc","coins_sfx",this.getNextHighestDepth()).init("coins_snd",false);
         this.attachMovie("soundfx_mc","clickAnswer_sfx",this.getNextHighestDepth()).init("select_snd",false);
         this.attachMovie("soundfx_mc","rightAnswer_sfx",this.getNextHighestDepth()).init("right_snd",false);
         this.attachMovie("soundfx_mc","wrongAnswer_sfx",this.getNextHighestDepth()).init("wrongsnd",false);
         this.startGame();
      }
      else
      {
         this.attachMovie("soundfx_mc","showQuestion_sfx",this.getNextHighestDepth()).init("sphinx_show_question");
         this.attachMovie("soundfx_mc","clickAnswer_sfx",this.getNextHighestDepth()).init("sphinx_answer_click");
         this.attachMovie("soundfx_mc","rightAnswer_sfx",this.getNextHighestDepth()).init("sphinx_right");
         this.attachMovie("soundfx_mc","wrongAnswer_sfx",this.getNextHighestDepth()).init("sphinx_wrong");
      }
      this._User.addDistractionStats(this.type_str);
      this._mcPopup._visible = true;
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      if(this.endMessage_str != "")
      {
         this.clickOnClose();
         return undefined;
      }
      if(!this.selectAnswer_bln)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("popup_select_answer"),5);
         return undefined;
      }
      _global.clearTimeout(this.timeInterval_num);
      this.timeInterval_num = null;
      if(!this.getAnswer())
      {
         if(this.questions_arr[this.currentQuestions_num].t == "s")
         {
            this.clickOnClose();
         }
         else
         {
            this.wrongAnswer_sfx.playSound(1);
            this.bWon = false;
            this.endGame("wrong");
         }
         return undefined;
      }
      if(this.currentQuestions_num == this.questions_arr.length - 1)
      {
         this.bWon = true;
         this.endGame("end");
      }
      if(this.currentQuestions_num == 0)
      {
         if(this.questions_arr[this.currentQuestions_num].t == "s")
         {
            this._User.changeBalance(- this.gameCost_num);
         }
         this._User.setDistraction(this.type_str);
         this.zoneDistraction_mc.startDistraction();
      }
      if(this.currentQuestions_num != 0)
      {
         this.rightAnswer_sfx.playSound(1);
      }
      this.currentQuestions_num += 1;
      this.play();
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      if(this.currentQuestions_num > 0)
      {
         this._User.addDistractionStats(this.type_str,this.bWon);
      }
      this.zone_mc.henchmanContinueHunting();
      this.zoneDistraction_mc.stopDistraction(this.currentQuestions_num);
      _global.setTimeout(this,"closePopup",100);
      this.closePopup();
   }
   function setCenterMes(__str)
   {
      var _loc2_;
      if(this.question_mc.mes_txt == null)
      {
         _loc2_ = this.question_mc.createTextField("mes_txt",1,10,10,450,100);
         this.setDefaultFont(_loc2_);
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
            this.coins_sfx.playSound(1);
            this._mcRoot.User.changeBalance(this.priseCnt_num);
         }
         return undefined;
      }
      this.timeInterval_num = _global.setTimeout(this,"delSeconds",500);
   }
   function delSeconds(Void)
   {
      if(this.currentTime_num == 0)
      {
         this.endGame("timeout");
      }
      else
      {
         this.currentTime_num = this.currentTime_num - 1;
         this.time_txt.text = "0:" + (this.currentTime_num >= 10 ? this.currentTime_num : "0" + this.currentTime_num.toString());
         this.timeInterval_num = _global.setTimeout(this,"delSeconds",1000);
      }
   }
   function setData(__xml)
   {
      this.data_xml = __xml;
      this.priseCnt_num = utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"prise",0);
      this.gameCost_num = utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"cost",0);
      this.questionsCnt_num = utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"cnt",0);
      this.questionsTime_num = utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"time",0);
      this.currentQuestions_num = 0;
      this.questions_arr = new Array();
      var _loc5_ = this.getQuestionObject(utils.xml.CXMLUtils.findChildByName(this.data_xml,"start",true),0,"s");
      if(_loc5_ != null)
      {
         this.questions_arr.push(_loc5_);
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"questions",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"question",true);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.questionsCnt_num)
      {
         _loc3_ = random(_loc4_.length);
         this.questions_arr.push(this.getQuestionObject(_loc4_[_loc3_]));
         _loc4_.splice(_loc3_,1);
         _loc2_ = _loc2_ + 1;
      }
      this.questions_arr.sort("id",Array.NUMERIC);
      if(this.isStart_bln)
      {
         this._parent.play();
         this.open_sfx.playSound(1);
      }
   }
   function startGame(Void)
   {
      if(this.data_xml != null)
      {
         this._parent.play();
         this.open_sfx.playSound(1);
      }
      else
      {
         this.isStart_bln = true;
      }
   }
   function endGame(__type)
   {
      _global.clearTimeout(this.timeInterval_num);
      this.timeInterval_num = null;
      this.endMessage_str = __type;
      this.play();
   }
   function getQuestionObject(__node, __id, __type)
   {
      if(__node == null)
      {
         return null;
      }
      var _loc5_ = __id != null ? __id : __node.attributes.id;
      var _loc7_ = __type != null ? __type : "q";
      var _loc3_ = __node.attributes.txt;
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(__node,"answer",true);
      return {id:_loc5_,q:_loc3_,a:_loc4_,t:__type};
   }
   function showQuestion(Void)
   {
      if(this.endMessage_str != "")
      {
         this.time_txt.text = "";
         this.setCenterMes(utils.xml.CXMLUtils.findChildByName(this.data_xml,this.endMessage_str,true).attributes.txt.toUpperCase());
         this.answer_mc.poz_mc.removeMovieClip();
         this.gotoAndPlay(2);
         _global.setTimeout(this,"onCloseClick",5000);
         return undefined;
      }
      this.showQuestion_sfx.playSound(1);
      this.time_txt.text = "0:" + this.questionsTime_num.toString();
      this.currentTime_num = this.questionsTime_num;
      this.selectAnswer_bln = false;
      this.setCenterMes(this.questions_arr[this.currentQuestions_num].q.toUpperCase());
      var _loc8_ = this.answer_mc.createEmptyMovieClip("poz_mc",1);
      var _loc10_ = this.questions_arr[this.currentQuestions_num].a;
      var _loc12_ = 0;
      var _loc9_ = 0;
      var _loc4_ = 0;
      var _loc11_;
      var _loc3_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      while(_loc4_ < _loc10_.length)
      {
         _loc11_ = _loc4_ * (_loc4_ - 1 >= 0 ? _loc8_[(_loc4_ - 1).toString() + "_txt"]._height + 10 : 0);
         _loc3_ = _loc8_.createTextField(_loc4_.toString() + "_txt",_loc12_ = _loc12_ + 1,0,_loc11_,460,32);
         _loc3_.autoSize = "right";
         _loc3_.selectable = false;
         _loc3_.text = _loc10_[_loc4_].attributes.txt.toUpperCase();
         _loc3_.textColor = 9596467;
         this.setDefaultFont(_loc3_);
         _loc5_ = _loc3_.getTextFormat();
         _loc6_ = _loc5_.size;
         while(_loc6_ >= 8)
         {
            if(!(_loc3_.textWidth > _loc3_._width - 4 || _loc3_.textWidth > 440))
            {
               break;
            }
            _loc5_.size = _loc5_.size - 1;
            _loc3_.setTextFormat(_loc5_);
            _loc6_ = _loc6_ - 1;
         }
         _loc7_ = _loc8_.createClassObject(mx.controls.RadioButton,_loc4_.toString() + "_answ_rb",_loc12_ = _loc12_ + 1);
         _loc7_.groupName = "a";
         _loc7_.addEventListener("click",utils.delegate.DelegateX.create(this,this.onSelectAnswer));
         _loc7_._x = _loc3_._x + _loc3_._width + 10;
         _loc7_._y = _loc3_._y + _loc3_._height - _loc3_.textHeight + (_loc3_.textHeight / 2 - 16);
         _loc9_ = _loc3_._width <= _loc9_ ? _loc9_ : _loc3_._width;
         if(_loc10_[_loc4_].attributes.right == 1)
         {
            this.currentAnswerRight_num = _loc4_;
         }
         _loc4_ = _loc4_ + 1;
      }
      var _loc13_ = _loc9_ + 45;
      _loc8_._x = 247.5 - _loc13_ / 2 - (460 - _loc9_);
      _loc8_._y = 55 - (_loc8_._y + _loc8_._height) / 2;
      this.gotoAndPlay(2);
   }
   function onSelectAnswer(__obj)
   {
      this.selectAnswer_bln = true;
      this.clickAnswer_sfx.playSound(1);
   }
   function getAnswer(Void)
   {
      var _loc3_ = this.questions_arr[this.currentQuestions_num].a;
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.answer_mc.poz_mc[_loc2_.toString() + "_answ_rb"].selected && _loc3_[_loc2_].attributes.right == "1")
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
}
