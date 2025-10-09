void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("rajarnote001",oPC);
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
