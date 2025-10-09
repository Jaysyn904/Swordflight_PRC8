void main()
{
 object oPC=GetPCSpeaker();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 object oNote=GetObjectByTag("wp_knm004");

 SendMessageToPC(oPC,sMessage);
 GiveXPToCreature(oPC,nReward);
 SetMapPinEnabled(oNote,1);
}
