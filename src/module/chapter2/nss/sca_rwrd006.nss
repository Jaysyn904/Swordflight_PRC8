void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,35+d10());
}
