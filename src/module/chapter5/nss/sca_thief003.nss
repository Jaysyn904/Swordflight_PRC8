void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oTable=GetObjectByTag("pl_rogquest005");
 object oPotion=GetItemPossessedBy(oSelf,"NW_IT_MPOTION012");
 int nPotion=GetItemStackSize(oPotion);

 GiveXPToCreature(oPC,100);
 CreateItemOnObject("nw_it_mpotion012",oPC);
 SetItemStackSize(oPotion,nPotion-1);
 CreateItemOnObject("nw_it_gold",oTable,5000);
}
