int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (GetStringLeft(sArea,11)=="ar_merccamp")
  return FALSE;

 if (fQuest < 3.1)
  return FALSE;

 return TRUE;
}
