int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"WDRAGONSLAIN");

 if (nQuest==TRUE)
  return TRUE;

 return FALSE;
}
