int StartingConditional()
{
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nDone=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (fQuest==2.3 && nDone < 2)
  return TRUE;

 return FALSE;
}
