int StartingConditional()
{
 object oAltar=GetObjectByTag("pl_doomaltar003");
 int nQuest=GetLocalInt(oAltar,"PCTALK");

 if (nQuest < 1)
  return FALSE;

 return TRUE;
}
