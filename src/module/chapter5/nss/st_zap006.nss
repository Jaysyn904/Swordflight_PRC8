void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"BLASTDONE");
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nGood=GetGoodEvilValue(oPC);
 int nHit=nGood+nGood/4;
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eBlastA=EffectDamage(nHit,DAMAGE_TYPE_DIVINE);
 effect eBlastB=EffectDamage(nHit,DAMAGE_TYPE_NEGATIVE);
 object oLightA=GetNearestObjectByTag("pl_lichlight001",OBJECT_SELF,1);
 object oLightB=GetNearestObjectByTag("pl_lichlight001",OBJECT_SELF,2);


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlastA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlastB,oPC);
 AssignCommand(oPC,SpeakString("Walking between the pillars seems to trigger the release of some sort of magic."));
 DestroyObject(oLightA);
 DestroyObject(oLightB);
 SetLocalInt(OBJECT_SELF,"BLASTDONE",TRUE);
}
