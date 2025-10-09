#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"INACTIVE");
 effect eDark=EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark005","ss_dark006","****");
 location lPC=GetLocation(oPC);
 int nTalk=GetLocalInt(GetModule(),"UNDEADTREETALK");
 object oZar=GetObjectByTag("zarala001");

 if (nDone==TRUE)
  return;

 if (GetObjectType(oPC) != OBJECT_TYPE_CREATURE)
  return;

 if (!spellsIsTarget(oPC,SPELL_TARGET_STANDARDHOSTILE,OBJECT_SELF))
  return;

 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eDark,lPC,45.0);
 FloatingTextStringOnCreature("The roots and branches of the seemingly dead trees here suddenly become active, striking at you.",oPC);
 SetLocalInt(OBJECT_SELF,"INACTIVE",TRUE);
 DelayCommand(240.0,ExecuteScript("st_zap004",OBJECT_SELF));

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && nTalk==FALSE)
  {
   AssignCommand(oZar,SpeakString("Are these...undead trees? I've never heard of such a thing."));
   SetLocalInt(GetModule(),"UNDEADTREETALK",TRUE);
  }
}
