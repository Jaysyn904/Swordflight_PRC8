//Check if PC is a member of the Thieves' Guild
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild");

 if (nGuild >= 4)
  return TRUE;

 return FALSE;
}
