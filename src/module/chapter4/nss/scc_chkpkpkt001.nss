//Check if PC can pickpocket
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasSkill(SKILL_PICK_POCKET,oPC))
  return TRUE;

 return FALSE;
}
