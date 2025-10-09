void main()
{
 object oDoor=GetObjectByTag("dr_krakinn009");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
}
