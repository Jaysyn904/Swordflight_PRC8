int StartingConditional()
{
 object oPC=GetPCSpeaker();
 effect ePC=GetFirstEffect(oPC);
 int nCheck=0;

 while (GetIsEffectValid(ePC) && nCheck==0)
  {
	if (GetEffectType(ePC)==EFFECT_TYPE_TRUESEEING)
	nCheck=1;

    if (GetHasSpellEffect(SPELL_TRUE_SEEING, oPC) == TRUE)
    nCheck=1;

   ePC=GetNextEffect(oPC);
  }

 if (nCheck==1)
  return TRUE;

 return FALSE;
}
