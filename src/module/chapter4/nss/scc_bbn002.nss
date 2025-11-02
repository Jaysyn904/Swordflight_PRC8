//Check if PC is a base class w/ the Rage feature.
//Also includes random factor.

#include "prc_class_const"

int StartingConditional()
{
	int nRnd=d6();

	if (nRnd >1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_BARBARIAN,GetPCSpeaker()) >= 1)
		return TRUE;
  
	if (GetLevelByClass(CLASS_TYPE_SOHEI,GetPCSpeaker()) >= 1)
		return TRUE;
		
	if (GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER,GetPCSpeaker()) >= 5)
		return TRUE;		
  
	if (GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS,GetPCSpeaker()) >= 2)
		return TRUE; 

	return FALSE;
}