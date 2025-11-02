int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sTag=GetTag(oArea);
 int nQuest=GetLocalInt(oArea,"ILLUSION");

 if (nQuest < 1)
  return FALSE;

 if (GetStringLeft(sTag,11)=="ar_illusion")
  return TRUE;

 return FALSE;
}
