void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,20);
 CreateItemOnObject("snack001",oPC);
}
