void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD2");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,250);
}
