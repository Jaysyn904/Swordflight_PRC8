int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_ambush002" || sArea=="ar_xsharpwood003")
  return FALSE;

 if (fQuest > 1.2)
  return TRUE;

 return FALSE;
}
