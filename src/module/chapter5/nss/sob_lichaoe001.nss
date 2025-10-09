void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eCold=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 effect eFlame=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");
 effect eFire=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 effect eBlade=EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****");
 //effect eDark=EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark001","ss_dark002","****");
 //location lDarkA=GetLocation(GetObjectByTag("wp_lichaoe001"));
 //location lDarkB=GetLocation(GetObjectByTag("wp_lichaoe002"));
 //location lDarkC=GetLocation(GetObjectByTag("wp_lichaoe003"));
 location lWallA=GetLocation(GetObjectByTag("wp_lichaoe004"));
 location lWallB=GetLocation(GetObjectByTag("wp_lichaoe005"));
 location lWallC=GetLocation(GetObjectByTag("wp_lichaoe006"));
 location lWallD=GetLocation(GetObjectByTag("wp_lichaoe007"));
 location lCloudA=GetLocation(GetObjectByTag("wp_lichaoe008"));
 location lCloudB=GetLocation(GetObjectByTag("wp_lichaoe009"));
 location lCloudC=GetLocation(GetObjectByTag("wp_lichaoe010"));


 if (nEvent==100)
  {
   //ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkA);
   //ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkB);
   //ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDarkC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lWallC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lCloudA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFlame,lCloudB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lCloudC);
  }
}
