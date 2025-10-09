//Supplies Shuriken of various types
#include "NW_O2_CONINCLUDE"
void main()

{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=20+Random(15);
 int nRndB=Random(2)+1;
 int nRndC=15+Random(20);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
  {
   nRndA=nRndA+15;
   nRndC=nRndC+10;
  }

 if (nAlign==ALIGNMENT_EVIL)
  CreateItemOnObject("manytalon005",OBJECT_SELF,nRndA);

 else
  CreateItemOnObject("ojydostar005",OBJECT_SELF,nRndA);

 if (nRndB==1)
  CreateItemOnObject("flamestar005",OBJECT_SELF,nRndC);

 else
  CreateItemOnObject("tboldshrkn005",OBJECT_SELF,nRndC);

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
