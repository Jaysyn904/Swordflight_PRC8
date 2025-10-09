const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

#include "nw_i0_generic"

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oEnemy=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);

   if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
    {
     SetIsDestroyable(FALSE,TRUE,TRUE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),OBJECT_SELF);
    }

   else if(nUser == EVENT_HEARTBEAT && GetIsObjectValid(oEnemy)) //HEARTBEAT
    {
     DetermineCombatRound(oEnemy);
    }

}
