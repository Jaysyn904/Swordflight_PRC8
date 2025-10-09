void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD2");

 CreateItemOnObject("nw_wmgwn004",oPC); //Wand of Missiles
 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,250);
}
