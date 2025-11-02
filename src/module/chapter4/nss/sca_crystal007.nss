#include "prc_inc_util"
//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 PRCForceRest(oPC);
 SetLocalFloat(GetModule(),"ALCOHOL",0.0);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
    PRCForceRest(oZar);
  }

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  {
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSchnel);
    PRCForceRest(oSchnel);
  }

 if (GetIsObjectValid(oAnimal))
  {
   PRCForceRest(oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
  }

 if (GetIsObjectValid(oFamiliar))
  {
   PRCForceRest(oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
  }

 SendMessageToPC(oPC,"The crystal's power is used.");
 GiveXPToCreature(oPC,75+nSpCraft+d10(2));
 SendMessageToPC(oPC,"Special XP Boost: ");
 GiveXPToCreature(oPC,300);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
