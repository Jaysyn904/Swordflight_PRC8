int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild");

 if (nGuild==2)
  return TRUE;

 return FALSE;
}
