//Check if PC is an assassin.

#include "prc_class_const"

int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_ASSASSIN,GetPCSpeaker()) >= 1)
  return TRUE;

	return FALSE;
}