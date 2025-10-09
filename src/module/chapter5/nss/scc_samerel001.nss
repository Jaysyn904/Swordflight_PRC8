//Check if PC and NPC belong to the same religion
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sDeityA=GetDeity(OBJECT_SELF);
 string sDeityB=GetDeity(oPC);

 if (sDeityA==sDeityB)
  return TRUE;

 return FALSE;
}
