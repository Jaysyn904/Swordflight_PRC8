void main()
{
 int nEvent=GetUserDefinedEventNumber();
 effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 location lCloudA=GetLocation(GetObjectByTag("wp_acidpool001"));

if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lCloudA);
  }
}
