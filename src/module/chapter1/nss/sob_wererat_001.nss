#include "nw_i0_generic"

void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 object oWererat=GetNearestObjectByTag("wererat001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsObjectValid(oWererat) && nDone==FALSE)
  {
   AdjustReputation(oPC,oWererat,-100);

   if (GetGender(oPC)==GENDER_FEMALE)
    {
     AssignCommand(oWererat,SpeakString("The fool has unlocked the door. Let us rend her to shreds!"));
    }

   else
    {
     AssignCommand(oWererat,SpeakString("The fool has unlocked the door. Let us rend him to shreds!"));
    }

   AssignCommand(oWererat,DetermineCombatRound());
   AssignCommand(oWererat,SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK));
   ActionOpenDoor(OBJECT_SELF);
  }
}
