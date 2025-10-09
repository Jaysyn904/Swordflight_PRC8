// check to see if the henchman has a spell memorized

int StartingConditional()
{
 int iResult=GetHasSpell(SPELL_CURE_CRITICAL_WOUNDS);

 if (iResult >= 1)
  return TRUE;

 return FALSE;
}
