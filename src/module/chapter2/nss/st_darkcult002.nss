void main()
{
 object oPC=GetEnteringObject();
 object oDoor=GetObjectByTag("dr_darkcult201");
 object oBoneA=GetObjectByTag("cultbones201");
 object oBoneB=GetObjectByTag("cultbones202");
 object oBoneC=GetObjectByTag("cultbones203");
 location lPC=GetLocation(oPC);
 effect eDestroy=EffectDeath(TRUE);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SetPlotFlag(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoor);
   SignalEvent(oBoneA,EventUserDefined(100));
   SignalEvent(oBoneB,EventUserDefined(100));
   SignalEvent(oBoneC,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
