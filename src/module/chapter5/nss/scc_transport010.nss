int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest < 2.4)
  return FALSE;

 if (fQuest > 3.4) //2.6
  return FALSE;

 return TRUE;
}
