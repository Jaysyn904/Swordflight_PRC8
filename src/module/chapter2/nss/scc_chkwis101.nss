//Set Wisdom Check
//Returns true automatically if attribute is high enough (15+).
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);

 if (nWis >= 15)
  return TRUE;

 return FALSE;
}
