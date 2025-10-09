void main()
{
 object oPC=GetPCSpeaker();
 object oCert=GetItemPossessedBy(OBJECT_SELF,"certificate001");

 SendMessageToPC(oPC,"You have encouraged the Customs Inspector to reform his corrupt ways.");
 GiveXPToCreature(oPC,75);
 ActionGiveItem(oCert,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
