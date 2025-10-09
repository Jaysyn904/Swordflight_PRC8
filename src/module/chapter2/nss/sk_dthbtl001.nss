//Swamp Beetle OnDeath Event
//Based on Stink Beetle OnDeath Event: "nw_c2_stnkbtdie"

void main()
{
 effect eAOE = EffectAreaOfEffect(AOE_PER_FOGKILL,"nw_s0_cloudkilla","nw_s0_clouldkillc","nw_s0_cloudkillb");
 location lTarget=GetLocation(OBJECT_SELF);

 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eAOE,lTarget,RoundsToSeconds(3));
}
