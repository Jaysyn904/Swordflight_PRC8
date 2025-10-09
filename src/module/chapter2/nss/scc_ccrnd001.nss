
//Modified version of "nw_d2_gen_combat"
/*
    Check to see whether the NPC has an initialized
    NPC is using SetSpecialCombatConversationStart
    Also includes random factor.
*/


#include "NW_I0_GENERIC"

int StartingConditional()
{
 //object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 //object oPC=GetLocalObject(OBJECT_SELF,"PCSPEAK");'
 int nRnd=Random(3);

 if (nRnd == 2)
  return FALSE;

 if(GetSpawnInCondition(NW_FLAG_SPECIAL_COMBAT_CONVERSATION))
  {
    if(!GetIsObjectValid(GetPCSpeaker()))
     {
       return TRUE;
     }
  }

 return FALSE;
}

