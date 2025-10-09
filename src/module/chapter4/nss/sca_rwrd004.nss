void main()
{
 object oPC=GetPCSpeaker();
 int nGold=3800+d100();

 GiveXPToCreature(oPC,80);
 GiveGoldToCreature(oPC,nGold);
}
