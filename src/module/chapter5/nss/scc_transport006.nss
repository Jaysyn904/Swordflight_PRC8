int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"GHOULHUNT");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_clrquest001")
  return FALSE;

 if (nQuest > 0)
  return TRUE;

 return FALSE;
}
