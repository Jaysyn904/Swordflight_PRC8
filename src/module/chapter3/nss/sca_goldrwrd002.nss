void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,nReward);
}
