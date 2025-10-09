void main()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(OBJECT_SELF,"ruinkey401");

 ActionGiveItem(oKey,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
