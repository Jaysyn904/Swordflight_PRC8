// check to see if the henchman has a spell memorized

int StartingConditional()
{
 int iResult=GetHasSpell(SPELL_HEAL);

 if (iResult >= 1)
  return TRUE;

 return FALSE;
}
