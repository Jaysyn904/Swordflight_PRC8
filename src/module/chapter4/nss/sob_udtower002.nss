void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eTntcl=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark001","ss_dark002","****"));
 location lTntclA=GetLocation(GetObjectByTag("wp_lolth001"));
 location lTntclB=GetLocation(GetObjectByTag("wp_lolth002"));
 location lTntclC=GetLocation(GetObjectByTag("wp_lolth003"));
 location lTntclD=GetLocation(GetObjectByTag("wp_lolth004"));
 location lTntclE=GetLocation(GetObjectByTag("wp_lolth005"));
 location lTntclF=GetLocation(GetObjectByTag("wp_lolth006"));
 location lTntclG=GetLocation(GetObjectByTag("wp_lolth007"));
 location lTntclH=GetLocation(GetObjectByTag("wp_lolth008"));
 location lTntclI=GetLocation(GetObjectByTag("wp_lolth009"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclG);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclH);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclI);
  }
}
