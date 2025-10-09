//Cancel Trap if Wererat is killed beforehand.

void main()
{
 object oArea=GetArea(GetObjectByTag("wp_sewertrap101"));

 if (GetLocalInt(oArea,"RATTRAP") == 1)
  {
   SetLocalInt(oArea,"RATTRAP",0);
  }

 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
