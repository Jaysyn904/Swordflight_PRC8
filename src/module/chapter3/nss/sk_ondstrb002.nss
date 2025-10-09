void main()
{
 if (GetLocalInt(OBJECT_SELF,"PCTALK")==3)
  ExecuteScript("sk_ondstrb001", OBJECT_SELF);

 else
  ExecuteScript("nw_c2_default8", OBJECT_SELF);
}
