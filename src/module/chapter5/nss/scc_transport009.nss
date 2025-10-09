int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 //if (sArea=="ar_xsharpwood003")
  //return FALSE;

 if (fQuest==2.3)
  return TRUE;

 return FALSE;
}
