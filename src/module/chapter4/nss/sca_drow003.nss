void main()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(OBJECT_SELF,"drowkey001");

 DestroyObject(oKey);
 CreateItemOnObject("drowkey001",oPC);
}
