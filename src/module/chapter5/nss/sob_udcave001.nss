void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eDark=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_DARKNESS,"ss_dark007","****","ss_dark008"));
 location lDark=GetLocation(GetObjectByTag("pl_shdport001"));

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,lDark);
  }
}
