int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (GetStringLeft(sArea,14)=="ar_ulcaster001")
  return FALSE;

 if (fQuest < 3.7)
  return FALSE;

 return TRUE;
}
