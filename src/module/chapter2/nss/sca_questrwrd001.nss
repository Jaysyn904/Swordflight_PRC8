void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,200);
}
