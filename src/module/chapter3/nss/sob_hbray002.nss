void main()
{
 object oPort=GetNearestObjectByTag("pl_raytarget002");
 effect eBeam=EffectBeam(VFX_BEAM_EVIL,OBJECT_SELF,BODY_NODE_CHEST);
 int nStatus=GetLocalInt(GetArea(OBJECT_SELF),"ORBSTATUS");

 if (nStatus < 1)
  return;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPort,2.0);
}
