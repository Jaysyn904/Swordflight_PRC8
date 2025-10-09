void main()
{
 int nUser=GetUserDefinedEventNumber();
 effect eDark=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_DARKNESS,"ss_dark001","****","ss_dark002"));

 if (nUser==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,GetLocation(OBJECT_SELF));
   //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDark,OBJECT_SELF);
  }
}
