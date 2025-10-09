#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;
 int nXP=GetJournalQuestExperience("j_raythan");


 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   int nAlignA=GetAlignmentGoodEvil(oPC);
   int nAlignB=GetAlignmentLawChaos(oPC);
   object oZar=GetObjectByTag("zarala001");
   int nZar=GetLocalInt(GetModule(),"ZARINFLUENCE");

   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,30000);

   if (nAlignB==ALIGNMENT_LAWFUL)
    AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);

   if (nAlignA==ALIGNMENT_GOOD)
    AdjustAlignment(oPC,ALIGNMENT_EVIL,4);

   else if (nAlignA==ALIGNMENT_NEUTRAL)
    AdjustAlignment(oPC,ALIGNMENT_EVIL,3);

   else
    AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

   AddJournalQuestEntry("j_raythan",7,oPC);

   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    {
     AdjustAlignment(oZar,ALIGNMENT_EVIL,1);
     SetLocalInt(GetModule(),"ZARINFLUENCE",nZar-1);
     AssignCommand(oZar,SpeakString("You're just going to take the gold? Well...I guess we can make better use of it than a bunch of silly merchants."));
     GiveXPToCreature(oPC,25);
     FloatingTextStringOnCreature("You have influenced Zarala to move closer to your beliefs.",oPC);
     DelayCommand(1.0,FloatingTextStringOnCreature("Zarala's alignment has shifted 1 point towards evil.",oPC));
    }
  }

 else if (nEvent == X2_ITEM_EVENT_ACQUIRE)
  {
   oPC=GetModuleItemAcquiredBy();
   oItem=GetModuleItemAcquired();
   int nDone=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_raythan");
   object oRay=GetNearestObjectByTag("raythan001");

   if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
    oPC=GetMaster(oPC);

   if (GetIsPC(oPC) && nDone < 5)
    {
     if (!GetIsDead(oRay))
      SetLocalInt(oRay,"PCTALK",4);

     GiveXPToCreature(oPC,nXP/2);
     SendMessageToPC(oPC,"You have acquired Ronan Raythan's gold.");
     AddJournalQuestEntry("j_raythan",5,oPC);
    }
  }
}
