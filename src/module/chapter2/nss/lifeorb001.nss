#include "x2_inc_switches"
#include "nw_i0_plot"
#include "X0_INC_HENAI"
#include "s_library002"
#include "prc_inc_racial"

//Applies an XP penalty to the player using the item
//Modified version of function in default respawn script
void ApplyPenalty(object oDead)
{
    int nXP = GetXP(oDead);
    int nPenalty = 10 * GetHitDice(oDead);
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
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;
 object oTarg;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   oTarg=GetItemActivatedTarget();
   int nRace=MyPRCGetRacialType(oTarg);
   string sTag=GetTag(oTarg);

   /*if (GetItemCharges(oItem)<= 1)
    {
     SetPlotFlag(oItem,FALSE);
    }*/

   if (!GetIsDead(oTarg))
    {
     FloatingTextStringOnCreature("The target is not dead, so the orb does nothing.",oPC);
    }

   else if (GetLocalInt(oTarg,"NORAISE")==TRUE)
    {
     FloatingTextStringOnCreature("You would not want to raise this person.",oPC);
    }

   else if (nRace==RACIAL_TYPE_ELEMENTAL || nRace==RACIAL_TYPE_OUTSIDER)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oTarg);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oTarg)), oTarg);
     RemoveEffects(oTarg);
     ApplyPenalty(oPC);

      //Have Zarala rejoin as a Henchman
      if (sTag=="zarala001" || sTag=="ishadin001" || sTag=="chelys001")
       {
        //restore merchant faction to neutral?
        //SetStandardFactionReputation(STANDARD_FACTION_MERCHANT, 50, oPC);

        ClearPersonalReputation(oPC, oTarg);
        AssignCommand(oTarg, SurrenderToEnemies());
        AssignCommand(oTarg, ClearAllActions(TRUE));
        string sFile = GetDialogFileToUse(oPC);

        // * reset henchmen attack state - Oct 28 (BK)
        SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE, oTarg);
        SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE, oTarg);

        // Feb 11, 2004 - Jon: Don't fire the HireHenchman function if the
        // henchman is already oCaster's associate. Fixes a silly little problem
        // that occured when you try to raise a henchman who wasn't actually dead.
        // Add GetPlayerHasHired(GetPCSpeaker()))in case raising potential henchman before first hiring

        if(GetMaster(oTarg)!=oPC && GetPlayerHasHired(oPC,oTarg))
         {
          HireHench(oPC,oTarg,TRUE);

          if (sTag=="zarala001")
           {
            AssignCommand(oTarg,SpeakString("Thanks for raising me. I thought that I had met my doom."));
           }

          else if (sTag=="ishadin001")
           {
            AssignCommand(oTarg,SpeakString("It seems Ilmater has not yet seen fit to release me from my duties."));
           }

          else if (sTag=="chelys001")
           {
            AssignCommand(oTarg,SpeakString("I do not give in to death easily."));
           }
          }
        }
    }

   else
    {
     FloatingTextStringOnCreature("The orb can only resurrect creatures of extra-planar origin.",oPC);
    }

  }
}
