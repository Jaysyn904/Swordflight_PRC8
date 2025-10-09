void main()
{
 object oPC=GetFirstPC();
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sTag=GetTag(oWeapon);

 FloatingTextStringOnCreature("Weapon Tag: "+sTag,oPC);
}
