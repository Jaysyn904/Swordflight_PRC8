void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eCold=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 location lAcidA=GetLocation(GetObjectByTag("wp_mfcloud001"));
 location lAcidB=GetLocation(GetObjectByTag("wp_mfcloud002"));
 location lAcidC=GetLocation(GetObjectByTag("wp_mfcloud003"));
 location lAcidD=GetLocation(GetObjectByTag("wp_mfcloud004"));
 location lAcidE=GetLocation(GetObjectByTag("wp_mfcloud005"));
 location lAcidF=GetLocation(GetObjectByTag("wp_mfcloud006"));
 location lAcidG=GetLocation(GetObjectByTag("wp_mfcloud007"));
 location lAcidH=GetLocation(GetObjectByTag("wp_mfcloud008"));
 location lColdA=GetLocation(GetObjectByTag("wp_mfcloud009"));
 location lColdB=GetLocation(GetObjectByTag("wp_mfcloud010"));
 location lColdC=GetLocation(GetObjectByTag("wp_mfcloud011"));
 location lColdD=GetLocation(GetObjectByTag("wp_mfcloud012"));
 location lColdE=GetLocation(GetObjectByTag("wp_mfcloud013"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidG);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidH);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lColdA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lColdB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lColdC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lColdD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lColdE);
  }
}
