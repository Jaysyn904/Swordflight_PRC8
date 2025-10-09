//Set Intelligence Check
//Returns true automatically if attribute is high enough (15+).

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nInt=GetAbilityScore(oPC,ABILITY_INTELLIGENCE);

 if (nInt >= 15)
  return TRUE;

 return FALSE;
}
