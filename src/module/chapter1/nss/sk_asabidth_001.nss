//OnDeath script for Asabi
//Based on NW_C2_DEFAULT7

#include "x0_i0_spawncond"

void main()
{
 int nAsabi;

 if (GetTag(OBJECT_SELF)=="asabi009")
  {
   nAsabi=GetLocalInt(GetModule(),"ASABIDEFEAT")+8;
  }

 else
  {
   nAsabi=GetLocalInt(GetModule(),"ASABIDEFEAT")+1;
  }

 SetLocalInt(GetModule(),"ASABIDEFEAT",nAsabi);


    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
    ExecuteScript("prc_npc_death", OBJECT_SELF);
}
