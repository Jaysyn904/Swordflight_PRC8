int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild");
 int nAssassin=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_assassinA");
 int nThief=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefA");

 if (nGuild < 4)
  return FALSE;

 if (nAssassin > 1)
  return TRUE;

 if (nThief < 1)
  return FALSE;

 return TRUE;
}
