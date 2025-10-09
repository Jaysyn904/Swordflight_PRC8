int StartingConditional()
{
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nBanter=GetLocalInt(oMod,"HENCHBANTER");

 if (fQuest < 3.7)
  return FALSE;

 if (nBanter > 1)
  return FALSE;

 return TRUE;
}
