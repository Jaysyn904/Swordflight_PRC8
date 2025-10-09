int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);
 /*int nCheck=GetLocalInt(oArea,"NONRANDOM");

 if (nCheck==TRUE)
  return FALSE;*/

 if (sArea=="darkclmprt201")
  return FALSE;

 if (sArea=="darkclmprt301")
  return FALSE;

 return TRUE;
}
