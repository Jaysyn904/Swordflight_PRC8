//Check if PC belongs to a class focused heavily on spell-casting.
//Also includes random factor.
#include "prc_class_const"

int StartingConditional()
{
 int nRnd=d6();
 object oPC=GetPCSpeaker();

 if (nRnd > 1)
  return FALSE;

int iSpellcaster	= GetLevelByClass(CLASS_TYPE_CLERIC, oPC) 	
					+ GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
					+ GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
					+ GetLevelByClass(CLASS_TYPE_HEALER, oPC)
					+ GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
					+ GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
					+ GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
					+ GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
					+ GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
					+ GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
					+ GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
					+ GetLevelByClass(CLASS_TYPE_DRUID, oPC)
					+ GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
					+ GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
					+ GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
					+ GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
					+ GetLevelByClass(CLASS_TYPE_WARLOCK, oPC);

 if (iSpellcaster >= 1)
  return TRUE;

 return FALSE;
}
