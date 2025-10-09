#include "s_library001"

void main()
{
 object oPC=GetLastUsedBy();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 string sDom=GetStringLeft(GetTag(oDom),5);

 if (GetIsObjectValid(oDom) && sDom=="shark")
  {
   FloatingTextStringOnCreature("You cannot take a shark out of the water. You must release this dominated creature before climbing the ladder.",oPC);
  }

 else
  FullJump(oPC,lDest);
}
