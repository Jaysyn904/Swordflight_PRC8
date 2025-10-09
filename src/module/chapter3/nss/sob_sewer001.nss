void main()
{
 int nUser=GetUserDefinedEventNumber();
 effect eFog=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003"));

 if (nUser==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,GetLocation(OBJECT_SELF));
  }
}
