int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWeight=GetWeight(oPC);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC);

 if (nMod < 1)
  {
   nMod=1;
  }

 if (nWeight > (200 * nMod))
  return TRUE;

 return FALSE;
}
