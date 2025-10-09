/*Very Easy Dexterity Check
Chance of success:
20+: 100% chance of success.
18-19: 90% chance of success.
16-17: 80% chance of success.
14-15: 70% chance of success.
12-13: 60% chance of success.
10-11: 50% chance of success.
8-9: 40% chance of success.
6-7: 30% chance of success.
*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 //int nDex=GetAbilityScore(oPC,ABILITY_DEXTERITY);
 int nMod=GetAbilityModifier(ABILITY_DEXTERITY,oPC);
 int nRnd=d10()+nMod;

 if (nRnd >= 6)
  return TRUE;

 return FALSE;
}
