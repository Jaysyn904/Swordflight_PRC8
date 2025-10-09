int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wererat");

 if (nGuild < 2)
  return TRUE;

 return FALSE;
}
