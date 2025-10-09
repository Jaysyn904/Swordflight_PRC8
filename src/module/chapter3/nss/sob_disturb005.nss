void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 object oArea=GetArea(OBJECT_SELF);
 int nAsc=GetAssociateType(oPC);
 object oItem=GetInventoryDisturbItem();
 string sID=GetStringLeft(GetTag(oItem),10);
 effect eVisA=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDamA=EffectDamage(d8(8),DAMAGE_TYPE_NEGATIVE);
 effect eHitA=EffectLinkEffects(eVisA,eDamA);
 effect eVisB=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eDamB=EffectDamage(d8(8));
 effect eHitB=EffectLinkEffects(eVisB,eDamB);


 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && sID=="sandarbone")
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
   FloatingTextStringOnCreature("Evil +1: It appears some power desires these bones to stay put.",oPC);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
  }

 else if (nType==INVENTORY_DISTURB_TYPE_ADDED && sID=="sandarbone")
  {
   FloatingTextStringOnCreature("Good +1: You return the bones to their proper resting place",oPC);
   AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
  }
}
