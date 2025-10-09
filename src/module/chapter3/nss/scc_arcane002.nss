//Check if PC is an arcane spellcaster, bards excluded.
//Also includes random factor.

#include "prc_class_const"

int StartingConditional()
{
 int nRnd=d4();
 object oPC=GetPCSpeaker();

 if (nRnd > 1)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)	 	 
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)>= 1)
  return TRUE;

 return FALSE;
}
