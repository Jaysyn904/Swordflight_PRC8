void main()
{
 object oPC=GetPCSpeaker();
 object oCert=GetItemPossessedBy(OBJECT_SELF,"certificate001");

 ActionGiveItem(oCert,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
