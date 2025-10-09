void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eCold=EffectAreaOfEffect(AOE_PER_FOGMIND,"ss_coldfog001","ss_coldfog002","****");
 effect eFire=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 location lCloudA=GetLocation(GetObjectByTag("wp_darkecloud001"));
 location lCloudB=GetLocation(GetObjectByTag("wp_darkecloud002"));
 location lCloudC=GetLocation(GetObjectByTag("wp_darkecloud003"));
 location lCloudD=GetLocation(GetObjectByTag("wp_darkecloud004"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lCloudA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lCloudA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lCloudB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCold,lCloudC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lCloudD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFire,lCloudD);
  }
}
