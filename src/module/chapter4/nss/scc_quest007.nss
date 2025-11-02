int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oDoor=GetObjectByTag("dr_abolethx002");

 if (GetIsObjectValid(oDoor) && GetLocked(oDoor) && fQuest==2.3)
  return TRUE;

 return FALSE;
}
