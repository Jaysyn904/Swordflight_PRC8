/*Special Wisdom Check - automatically successful if and only if Wisdom is 15 or higher*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);

 if (nWis > 14)
  return TRUE;

 return FALSE;
}
