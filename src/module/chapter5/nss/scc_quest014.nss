int StartingConditional()
{
 object oMod=GetModule();
 int nCount=GetLocalInt(oMod,"UCANDLEDEATH");
 //float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (nCount > 9)
  return TRUE;

 return FALSE;
}
