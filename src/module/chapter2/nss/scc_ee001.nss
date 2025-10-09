int StartingConditional()
{
 int nClueA=GetLocalInt(GetObjectByTag("pl_eeq101"),"CLUECHECK");
 int nClueB=GetLocalInt(GetObjectByTag("pl_eeq102"),"CLUECHECK");
 int nClueC=GetLocalInt(GetObjectByTag("pl_eeq103"),"CLUECHECK");
 int nClueD=GetLocalInt(GetObjectByTag("pl_eeq104"),"CLUECHECK");
 int nClue=nClueA+nClueB+nClueC+nClueD;

 if (GetLocalInt(OBJECT_SELF,"CLUECHECK")==1)
  return FALSE;

 if (nClue==3)
  return TRUE;

 return FALSE;
}
