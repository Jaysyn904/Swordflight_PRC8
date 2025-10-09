void main()
{
 object oPC=GetPCSpeaker();
 int nGold=2000+Random(150)+10;

 GiveXPToCreature(oPC,50);
 GiveGoldToCreature(oPC,nGold);
 CreateItemOnObject("nw_it_mpotion012",oPC,2); //Potion of Heal
 CreateItemOnObject("vigrune001",oPC); //Rune of Reinvigoration
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
