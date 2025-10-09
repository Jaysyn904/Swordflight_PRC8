void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("dwarfkey001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
