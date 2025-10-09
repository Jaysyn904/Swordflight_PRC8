void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetNearestObjectByTag("dr_sewerdoortg002");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
