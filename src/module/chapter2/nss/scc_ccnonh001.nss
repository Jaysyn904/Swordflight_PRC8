
//Modified version of "nw_d2_gen_combat"
/*
    Check to see whether the NPC has an initialized
    NPC is using SetSpecialCombatConversationStart
    Also check if non-human.
*/

#include "prc_inc_racial"
#include "NW_I0_GENERIC"

int StartingConditional()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 //object oPC=GetLocalObject(OBJECT_SELF,"PCSPEAK");
 int nRnd=Random(3);

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_HUMAN)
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

