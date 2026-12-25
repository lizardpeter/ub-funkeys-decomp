class org.as2lib.env.out.RootOut extends org.as2lib.env.out.Out
{
   function RootOut(level)
   {
      super("root");
      this.setLevel(level);
   }
   function setLevel(level)
   {
      if(!level)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("The RootOut instance is not allowed to have a level value of null.",this,arguments);
      }
      super.setLevel(level);
   }
}
