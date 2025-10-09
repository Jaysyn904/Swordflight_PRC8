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

 int nClr=GetLevelByClass(CLASS_TYPE_CLERIC,oPC)+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)+GetLevelByClass(CLASS_TYPE_HEALER,oPC)+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);
 int nPal=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nBlk=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
 int nAlign=GetAlignmentGoodEvil(oPC);


 if (nDone==FALSE)
  {
   if (nBlk+nClr >=1 && nAlign==ALIGNMENT_EVIL)
    {
     CreateItemOnObject("evilarmor006");
    }

   else if (nPal < 1 && GetClericPercent(oPC) > 0.50)
    {
     CreateItemOnObject("clericrobe005");
    }

   else if (nClr+nPal >= 1 && nAlign==ALIGNMENT_GOOD)
    {
     CreateItemOnObject("holyarmor005");
    }

   else if (nClr >= 1)
    {
     CreateItemOnObject("clericrobe005");
    }

   else
    {
     CreateItemOnObject("masterplate005");  //Masterwork Full Plate +5
    }

   /*if (nAlign==ALIGNMENT_EVIL)
    {
     CreateItemOnObject("divstrikewand002"); //Grim Wand of Battletide
    }

   else
    {
     CreateItemOnObject("divstrikewand001"); //Greater Wand of the Heavens
    }*/

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
