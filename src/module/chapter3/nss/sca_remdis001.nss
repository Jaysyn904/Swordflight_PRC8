void main()
{
 object oDoor=GetObjectByTag("dr_home033");
 object oNote=GetObjectByTag("wp_calande001");

 SetMapPinEnabled(oNote,1);
 SetLocked(oDoor,FALSE);
 SetLocalString(OBJECT_SELF,"MYMESSAGE","You have completed a quest.");
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
