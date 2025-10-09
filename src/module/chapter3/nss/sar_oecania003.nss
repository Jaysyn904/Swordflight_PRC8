void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oGol=GetObjectByTag("golemdf002");
 effect eDeath=SupernaturalEffect(EffectDeath());

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oGol,SetIsDestroyable(FALSE,FALSE,FALSE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oGol);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
