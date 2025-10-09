int StartingConditional()
{
 object oMod=GetModule();
 int nAmbush=GetLocalInt(oMod,"AMBUSHB");
 int nBanter=GetLocalInt(oMod,"HENCHBANTER");

 if (nAmbush < 1)
  return FALSE;

 if (nBanter > 0)
  return FALSE;

 return TRUE;
}
