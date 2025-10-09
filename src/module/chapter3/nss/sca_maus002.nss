void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"GOLDTAKE",4500);
 GiveXPToCreature(oPC,50);
}
