//Check if PC is a Weapon Master.s
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
