void main()
{
 int nEvent=GetUserDefinedEventNumber();
 //effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eCold=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 //effect eFlame=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");
 //effect eFire=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 //effect eBlade=EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****");
 effect eDark=EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark001","ss_dark002","****");
 location lDarkA=GetLocation(GetObjectByTag("wp_blkaoe001"));
 location lDarkB=GetLocation(GetObjectByTag("wp_blkaoe002"));
 location lDarkC=GetLocation(GetObjectByTag("wp_blkaoe003"));
 location lDarkD=GetLocation(GetObjectByTag("wp_blkaoe004"));
 location lDarkE=GetLocation(GetObjectByTag("wp_blkaoe005"));
 location lCloudA=GetLocation(GetObjectByTag("wp_blkaoe006"));


 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lCloudA);
  }
}
