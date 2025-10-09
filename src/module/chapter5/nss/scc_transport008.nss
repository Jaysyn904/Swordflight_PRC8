int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"LAGURON");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_mnkquest001")
  return FALSE;

 if (nQuest > 0)
  return TRUE;

 return FALSE;
}
