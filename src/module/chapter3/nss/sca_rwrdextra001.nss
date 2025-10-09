void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP2");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD2");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,nGold);
}
