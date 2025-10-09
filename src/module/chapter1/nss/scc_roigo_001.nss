int StartingConditional()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nJournal=GetLocalInt(GetPCSpeaker(),"NW_JOURNAL_ENTRYj_ruins");

 if (nTalk == FALSE && nJournal >=1)
 return TRUE;

 return FALSE;
}
