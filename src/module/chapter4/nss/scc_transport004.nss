int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"TUGHAUR");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_warquest001")
  return FALSE;

 if (nQuest > 0)
  return TRUE;

 return FALSE;
}
