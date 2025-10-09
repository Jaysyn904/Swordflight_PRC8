void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eWallA=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 effect eWallB=EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****");
 location lWallA=GetLocation(GetObjectByTag("wp_abysswall001"));
 location lWallB=GetLocation(GetObjectByTag("wp_abysswall002"));
 location lWallC=GetLocation(GetObjectByTag("wp_abysswall003"));
 location lWallD=GetLocation(GetObjectByTag("wp_abysswall004"));
 location lWallE=GetLocation(GetObjectByTag("wp_abysswall005"));
 location lWallF=GetLocation(GetObjectByTag("wp_abysswall006"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallF);
  }
}
