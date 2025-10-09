void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);

 FloatingTextStringOnCreature("The door leads nowhere. It was simply a decoy rigged with a trap.",oPC);
 GiveXPToCreature(oPC,15);
}
