//Check if PC belongs to the same religion.

int StartingConditional()
{
 if (GetDeity(OBJECT_SELF)==GetDeity(GetPCSpeaker()))
   return TRUE;

 return FALSE;
}
