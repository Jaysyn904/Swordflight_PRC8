void main()
{
 object oDoor=GetObjectByTag("dr_wrinn014");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
