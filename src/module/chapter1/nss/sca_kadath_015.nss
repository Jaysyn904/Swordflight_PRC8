void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,15);
 GiveGoldToCreature(oPC,60);
 SetLocalInt(OBJECT_SELF,"INTGOLD",1);
}
