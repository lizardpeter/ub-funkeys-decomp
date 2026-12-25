class org.as2lib.env.out.DefaultOutFactory extends org.as2lib.core.BasicClass implements org.as2lib.env.out.OutFactory
{
   function DefaultOutFactory()
   {
      super();
   }
   function createOut(name)
   {
      return new org.as2lib.env.out.Out(name);
   }
}
