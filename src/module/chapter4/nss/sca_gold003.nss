void main()
{
 object oPC=GetPCSpeaker();
 int nGold=10+d10(2)+d100();

 GiveGoldToCreature(oPC,nGold);
}
