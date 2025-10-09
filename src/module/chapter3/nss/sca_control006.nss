void main()
{
 effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 location lAcid=GetLocation(GetObjectByTag("wp_acidcloud010"));

 ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcid);
}
