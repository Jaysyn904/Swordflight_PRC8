void main()
{
 object oRope=GetObjectByTag("pl_ropetrans601");
 object oNote=GetObjectByTag("DST_pl_ropetrans602");

 SetUseableFlag(oRope,TRUE);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
