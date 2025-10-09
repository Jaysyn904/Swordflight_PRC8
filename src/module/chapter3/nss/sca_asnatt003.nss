void main()
{
 object oDoor=GetObjectByTag("dr_home027");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
