void main()
{
 object oPC=GetLastUnlocked();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 if (nXP < 1)
  nXP=25;

 if (sMessage=="")
  sMessage="You have unlocked an important door.";

 SendMessageToPC(oPC,sMessage);
 GiveXPToCreature(oPC,nXP);
}
