//Creates class-specific magical item in a placeable's inventory.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

float GetClericPercent(object oCleric)
 {
  int nLevel=GetHitDice(oCleric);
  int nCleric=GetLevelByClass(CLASS_TYPE_CLERIC,oCleric);
  float fLevel=IntToFloat(nLevel);
  float fCleric=IntToFloat(nCleric);
  float fPercent=fCleric/fLevel;

  return fPercent;
 }

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

	int nClr = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)						
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC);
	
	int nPal = GetLevelByClass(CLASS_TYPE_PALADIN,oPC)					
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
					
	int nCot=GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC);
	
 int nAlign=GetAlignmentGoodEvil(oPC);
 float fClr=GetClericPercent(oPC);


 if (nDone==FALSE)
  {
   if (nAlign != ALIGNMENT_GOOD && nClr >= 1)
    CreateItemOnObject("clericrobe004");

   else if (nPal+nCot < 1 && fClr > 0.50)
    CreateItemOnObject("clericrobe004");

   else
     CreateItemOnObject("holyarmor004");

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
