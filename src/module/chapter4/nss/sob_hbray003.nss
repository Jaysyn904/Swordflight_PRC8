void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 object oDoor=GetObjectByTag("dr_abolethx10"+sID);
 object oAzph=GetNearestObjectByTag("aboleth001");
 effect eBeamA=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);
 effect eBeamB=EffectBeam(VFX_BEAM_ODD,oDoor,BODY_NODE_CHEST);
 object oArea=GetArea(OBJECT_SELF);
 int nCombat=GetLocalInt(oArea,"COMBAT");

 if (nCombat==TRUE && !GetIsDead(oAzph))
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oDoor,2.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamB,oAzph,2.0);
  }
}
