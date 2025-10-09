// check to see if the henchman has a spell memorized

int StartingConditional()
{
 int iResult=GetHasSpell(SPELL_CURE_LIGHT_WOUNDS);

 if (iResult >= 1)
  return TRUE;

 return FALSE;
}
