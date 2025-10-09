void main()
{
 string sPort=GetLocalString(OBJECT_SELF,"MYPORT");
 object oPort=GetNearestObjectByTag(sPort);
 effect eBeam=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVE");

 if (nActive==FALSE)
  return;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPort,2.0);
}
