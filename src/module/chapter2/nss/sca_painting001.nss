void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("stlnpaint001",oPC);
 DestroyObject(OBJECT_SELF);
}
