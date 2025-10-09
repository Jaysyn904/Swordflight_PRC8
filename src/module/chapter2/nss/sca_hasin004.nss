void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oItem=GetItemPossessedBy(oSelf,"terozkey001");

 GiveXPToCreature(oPC,60);
 ActionGiveItem(oItem,oPC);
 SetLocalInt(oSelf,"PCTALK",2);
}
