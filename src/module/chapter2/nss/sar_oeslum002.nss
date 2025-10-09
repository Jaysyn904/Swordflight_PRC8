void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oAgentA=GetObjectByTag("slumagent101");
 object oAgentB=GetObjectByTag("slumagent102");
 object oAgentC=GetObjectByTag("slumagent103");
 object oAgentD=GetObjectByTag("slumagent104");
 object oAgentE=GetObjectByTag("slumagent105");
 effect eKill=EffectDeath();

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oAgentA);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oAgentB);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oAgentC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oAgentD);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oAgentE);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
