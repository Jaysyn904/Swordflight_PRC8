void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eTntcl=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark003","ss_dark004","****"));
 location lTntclA=GetLocation(GetObjectByTag("wp_hellfort006"));
 location lTntclB=GetLocation(GetObjectByTag("wp_hellfort007"));
 location lTntclC=GetLocation(GetObjectByTag("wp_hellfort008"));
 location lTntclD=GetLocation(GetObjectByTag("wp_hellfort009"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eTntcl,lTntclD);
  }
}
