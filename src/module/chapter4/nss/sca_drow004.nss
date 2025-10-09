void main()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(OBJECT_SELF,"drowkey002");

 DestroyObject(oKey);
 CreateItemOnObject("drowkey002",oPC);
}
