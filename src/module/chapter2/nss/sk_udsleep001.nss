//UserDefined Event script that puts NPC to sleep
//Based on x2_def_userdef

#include "nw_i0_generic"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 //object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);

 if(nUser == EVENT_HEARTBEAT)
  {
   if (GetHasEffect(EFFECT_TYPE_SLEEP,oSelf))
    {
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectVisualEffect(VFX_IMP_SLEEP),oSelf,5.0);
    }
  }

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
   {
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,EffectSleep(),oSelf);
   }
}
