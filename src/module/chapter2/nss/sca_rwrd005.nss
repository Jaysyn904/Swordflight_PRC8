void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,75+d10());
}
