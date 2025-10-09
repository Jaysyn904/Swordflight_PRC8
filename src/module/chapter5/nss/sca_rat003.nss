void main()
{
 object oDoor=GetObjectByTag("dr_candlekeep025");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
