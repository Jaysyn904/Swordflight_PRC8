void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eDark=EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark005","ss_dark006","****");
 location lOrbA=GetLocation(GetObjectByTag("wp_darkeorb003"));
 location lOrbB=GetLocation(GetObjectByTag("wp_darkeorb004"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lOrbA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lOrbB);
  }
}
