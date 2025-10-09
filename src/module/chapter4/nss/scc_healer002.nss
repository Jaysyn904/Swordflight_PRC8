#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
	int nClass = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)	
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
				
 talent tTalent=GetCreatureTalentBest(TALENT_CATEGORY_BENEFICIAL_HEALING_TOUCH,20,oPC);

 if (GetIsTalentValid(tTalent) == TRUE)
  return TRUE;

 if (nClass > 0)
  return TRUE;

 return FALSE;
}
