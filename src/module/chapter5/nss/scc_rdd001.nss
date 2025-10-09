//Check if PC is a Red Dragon Disciple
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_DRAGON_DISCIPLE,oPC))
  return TRUE;

 return FALSE;
}
