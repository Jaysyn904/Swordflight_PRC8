//OnRespawn Script
//ApplyPenalty function modified version of that in default respawn script:
//Player loses only 25 XP per level and no gold.
#include "nw_i0_plot"

//Applies an XP to the player respawning
void ApplyPenalty(object oDead)
{
    int nXP = GetXP(oDead);
    int nPenalty = 25 * GetHitDice(oDead);
    int nHD = GetHitDice(oDead);
    // * You can not lose a level with this respawning
    int nMin = ((nHD * (nHD - 1)) / 2) * 1000;

    int nNewXP = nXP - nPenalty;
    if (nNewXP < nMin)
       nNewXP = nMin;
    SetXP(oDead, nNewXP);
    /*int nGoldToTake =    FloatToInt(0.10 * GetGold(oDead));
    // * a cap of 10 000gp taken from you
    if (nGoldToTake > 10000)
    {
        nGoldToTake = 10000;
    }
    AssignCommand(oDead, TakeGoldFromCreature(nGoldToTake, oDead, TRUE));*/
    DelayCommand(4.0, FloatingTextStrRefOnCreature(58299, oDead, FALSE));
    //DelayCommand(4.8, FloatingTextStrRefOnCreature(58300, oDead, FALSE));

}

void main()
{
 object oPC=GetLastRespawnButtonPresser();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN")+1;
 //string sArea = GetTag(GetArea(oPC));
 object oDest=GetObjectByTag("respawn001");
 object oRspwnr=GetObjectByTag("respawner001");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oPC)), oPC);
 RemoveEffects(oPC);
 SetLocalInt(GetModule(),"RESPAWN",nRspwn);
 SetLocalLocation(GetModule(),"DEATHPOINT",GetLocation(oPC));
 AssignCommand(oPC,JumpToLocation(GetLocation(oDest)));

 if (nRspwn > 1)
  {
   ApplyPenalty(oPC);
  }

 else if (!IsInConversation(oRspwnr) && GetLocalInt(oRspwnr,"PCTALK") < 1)
  {
   AssignCommand(oRspwnr,DelayCommand(2.0,SpeakString
   ("This strange being is waiting for you to orient yourself. Perhaps you should speak to it.")));
  }

}
