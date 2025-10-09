void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 string sID=GetLocalString(oArea,"WAGONID");
 object oWagon=GetObjectByTag(sID);
 object oNote=GetObjectByTag("wp_"+sID);

 SetMapPinEnabled(oNote,1);
 SetLocalInt(oWagon,"DIRECT",TRUE);
 SetLocalInt(OBJECT_SELF,"SEARCHDONE",TRUE);
 GiveXPToCreature(oPC,40);
}
