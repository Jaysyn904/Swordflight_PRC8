void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(OBJECT_SELF,"NW_IT_GEM008");

 ActionGiveItem(oItem,oPC);
}
