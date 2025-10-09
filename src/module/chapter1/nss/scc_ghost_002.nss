int StartingConditional()
{
 if(GetLocalInt(GetPCSpeaker(), "NW_JOURNAL_ENTRYj_ghost") >= 1)
     return TRUE;

 return FALSE;
}
