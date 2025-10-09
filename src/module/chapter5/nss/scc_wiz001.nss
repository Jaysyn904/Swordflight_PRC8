//Check if PC is a wizard
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_WIZARD,oPC))
  return TRUE;

 return FALSE;
}
