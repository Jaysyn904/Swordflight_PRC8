void main()
{
 object oDoor=GetObjectByTag("dr_mazar001");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
