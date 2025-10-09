void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("leverpart001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
