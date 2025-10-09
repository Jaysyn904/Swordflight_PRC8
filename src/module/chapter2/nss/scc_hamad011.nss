int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest >= 2)
  return TRUE;

 return FALSE;
}
