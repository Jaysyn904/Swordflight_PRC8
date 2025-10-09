int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"WWOLFHUNT");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_drdquest001")
  return FALSE;

 if (nQuest > 0)
  return TRUE;

 return FALSE;
}
