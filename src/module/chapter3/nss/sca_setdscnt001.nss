void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"DISCOUNT",TRUE);
 SendMessageToPC(oPC,"In future you will get a discount on items purchased from this store, and a boost to the price of items sold to it.");
 GiveXPToCreature(oPC,50);
}
