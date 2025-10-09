int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"STHIEFHUNT");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_rogquest001")
  return FALSE;

 if (nQuest > 0)
  return TRUE;

 return FALSE;
}
