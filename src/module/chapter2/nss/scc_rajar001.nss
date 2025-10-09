int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild");

 if (nGuild < 1)
  return TRUE;

 return FALSE;
}
