void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,40);
 GiveGoldToCreature(oPC,50);
 CreateItemOnObject("snack001",oPC);
}
