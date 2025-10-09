void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,45+d6());
 GiveGoldToCreature(oPC,10+d100());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
