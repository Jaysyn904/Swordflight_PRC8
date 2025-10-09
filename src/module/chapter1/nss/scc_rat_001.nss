int StartingConditional()
{
   int nRat=GetLocalInt(GetModule(),"RATCOUNT");
   int nSalud=GetLocalInt(GetPCSpeaker(),"NW_JOURNAL_ENTRYj_rats");

   if (nRat > 0)
    return FALSE;

   if (nSalud < 1)
    return FALSE;

  return TRUE;
}
