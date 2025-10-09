int StartingConditional()
{
 object oSchnel=GetObjectByTag("schnella001");

 if (GetHasSpell(SPELL_MELFS_ACID_ARROW,oSchnel))
  return TRUE;

 return FALSE;
}
