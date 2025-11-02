void main()
{
 object oDerro=GetNearestObjectByTag("derro101");
 effect eBeam=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);

 if (GetIsObjectValid(oDerro) && !GetIsDead(oDerro) && GetDistanceBetween(oDerro,OBJECT_SELF) < 30.0)
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oDerro,2.0);
}
