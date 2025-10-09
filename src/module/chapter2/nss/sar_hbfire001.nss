void main()
{
 object oPC=GetFirstPC();
 object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oComp=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchC=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
 effect eHeat=EffectDamage(1,DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_S);
 int nTrap=GetLocalInt(oPC,"PLANETRAP");
 int nRnd=d2();

 if (nTrap==FALSE)
  return;

 if (nRnd==2)
  return;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

 if (GetIsObjectValid(oFam))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oFam);
  }

 if (GetIsObjectValid(oComp))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oComp);
  }

 if (GetIsObjectValid(oFam))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oSummon);
  }

 if (GetIsObjectValid(oHenchA))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oHenchA);
  }

 if (GetIsObjectValid(oHenchB))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oHenchB);
  }

 if (GetIsObjectValid(oHenchC))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oHenchC);
  }

 if (GetLocalInt(OBJECT_SELF,"MSGDONE")==FALSE)
  {
   AssignCommand(oPC,SpeakString("The heat here is blistering. It would be unhealthy to stay long."));
   SetLocalInt(OBJECT_SELF,"MSGDONE",TRUE);
  }
}
