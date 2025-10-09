void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 SendMessageToPC(oPC,sMessage);
 GiveXPToCreature(oPC,nReward);
}
