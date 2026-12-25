this.cur = new Date().getTime();
if(this.cur >= this.last + this.t)
{
   this.t2 = int((this.cur - this.last) / this.t);
   this.f();
   this.last += this.t * _root.t2;
}
gotoAndPlay(2);
