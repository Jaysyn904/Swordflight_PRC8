#include "prc_inc_util"

void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchC=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 PRCForceRest(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

 if (GetIsObjectValid(oHenchA))
  {
   PRCForceRest(oHenchA);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchA);
  }

 if (GetIsObjectValid(oHenchB))
  {
   PRCForceRest(oHenchB);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchB);
  }

 if (GetIsObjectValid(oHenchC))
  {
   PRCForceRest(oHenchC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchC);
  }
}
