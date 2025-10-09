void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("gadaranletter001",oPC);
 SetLocalInt(OBJECT_SELF,"GADDONE",TRUE);
}
