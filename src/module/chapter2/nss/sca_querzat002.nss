void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("qrztlist001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
