void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,90+d10());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
