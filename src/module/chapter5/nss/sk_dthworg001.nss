#include "x2_inc_compon"
#include "x0_i0_spawncond"
#include "x3_inc_horse"

void main()
{
    object oKiller=GetLastKiller();
    int nRnd=Random(10)+1;
    location lSelf=GetLocation(OBJECT_SELF);
    effect eKill=EffectDeath();
    effect eVis=EffectVisualEffect(VFX_COM_BLOOD_CRT_RED);
    effect eWound=EffectDamage(48+d6(6));
    object oGob;
    object oWolf;

    //Handles NPC killed by trap
    if (GetObjectType(oKiller) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oKiller)))
       {
        oKiller=GetTrapCreator(oKiller);
       }
     }

    if (nRnd > 4)
     {
      oGob=CreateObject(OBJECT_TYPE_CREATURE,"goblin014",lSelf);
      oWolf=CreateObject(OBJECT_TYPE_CREATURE,"worg001",lSelf);
      DelayCommand(0.25,ApplyEffectToObject(DURATION_TYPE_INSTANT,eWound,oGob));
      DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oWolf));
      DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oWolf));
      FloatingTextStringOnCreature("The worg mount is slain, but the goblin rider leaps clear.",oKiller,FALSE);
     }

    else if (nRnd > 1)
     {
      oGob=CreateObject(OBJECT_TYPE_CREATURE,"goblin014",lSelf);
      oWolf=CreateObject(OBJECT_TYPE_CREATURE,"worg001",lSelf);
      DelayCommand(0.25,ApplyEffectToObject(DURATION_TYPE_INSTANT,eWound,oWolf));
      DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oGob));
      DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oGob));
      FloatingTextStringOnCreature("The goblin rider is slain, but the worg mount continues to fight.",oKiller,FALSE);
     }


    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    // NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }
    craft_drop_items(oKiller);
}
