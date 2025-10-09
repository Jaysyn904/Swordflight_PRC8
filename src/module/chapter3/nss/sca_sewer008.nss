void main()
{
 object oPC=GetPCSpeaker();
 int nMod=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nXP;

 if (nMod < 0)
  nMod=0;

 nXP=50+(nMod*25);

 SendMessageToPC(oPC,"Experience reward for expanding your engineering knowledge (proportional to your intelligence):");
 GiveXPToCreature(oPC,nXP);
}
