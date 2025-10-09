void main()
{
 int nEvent=GetUserDefinedEventNumber();
 location lPillarA=GetLocation(GetObjectByTag("pl_portpillar202"));
 location lPillarB=GetLocation(GetObjectByTag("pl_portpillar203"));
 location lPillarC=GetLocation(GetObjectByTag("pl_portpillar204"));
 location lSwarmA=GetLocation(GetObjectByTag("wp_swarm001"));
 location lSwarmB=GetLocation(GetObjectByTag("wp_swarm002"));
 location lSwarmC=GetLocation(GetObjectByTag("wp_swarm003"));
 location lSwarmD=GetLocation(GetObjectByTag("wp_swarm004"));
 location lSwarmE=GetLocation(GetObjectByTag("wp_swarm005"));
 location lSwarmF=GetLocation(GetObjectByTag("wp_swarm006"));
 effect eFog=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_CREEPING_DOOM,"ss_bugfog001","ss_bugfog002","****"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lSwarmF);
  }
}
