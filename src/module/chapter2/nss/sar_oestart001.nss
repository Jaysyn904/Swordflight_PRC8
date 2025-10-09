//Initial Setup Script - Place in OnEnter Slot of Starting Area

#include "s_library001"
#include "prc_inc_racial"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(GetModule(),"STARTDONE");
 string sAname=GetAnimalCompanionName(oPC);
 string sFname=GetFamiliarName(oPC);
 int nLevel=GetHitDice(oPC);
 int nGold=GetGold(oPC);
 object oNote=GetItemPossessedBy(oPC,"rajarnote001");
 object oPlotjunkA=GetItemPossessedBy(oPC,"qxletter001");
 object oPlotjunkB=GetItemPossessedBy(oPC,"doornote002");
 object oPlotjunkC=GetItemPossessedBy(oPC,"portstone001");
 int nGender=GetGender(oPC);
 int nRace=MyPRCGetRacialType(oPC);
 object oMod=GetModule();
 int nZar=GetCampaignInt("SwordflightDB","ZARINFLUENCE1",oPC);
 int nZat=GetCampaignInt("SwordflightDB","ZATBOOK",oPC);
 int nGad=GetCampaignInt("SwordflightDB","GADUISH",oPC);
 int nHam=GetCampaignInt("SwordflightDB","HAMADTOLD",oPC);

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   //Update Journal
   AddJournalQuestEntry("j_story",1,oPC);
   AddJournalQuestEntry("j_galhadr",1,oPC);
   AddJournalQuestEntry("j_rajar",1,oPC);

   //Set Campaingn Variables
   SetLocalInt(oMod,"ZARINFLUENCE",nZar);
   SetLocalInt(oMod,"ZATQUEST1",nZar);
   SetLocalInt(oMod,"GADQUEST1",nGad);
   SetLocalInt(oMod,"HAMADTOLD1",nHam);

   //Set Tokens
   SetNatureToken(oPC);
   SetClassToken(oPC);
   SetOddClass(oPC);
   SetCustomToken(66110,sAname);
   SetCustomToken(66111,sFname);

   if (nGender==GENDER_FEMALE)
    {
     SetCustomToken(66112,"fair lady");
    }

   else
    {
     SetCustomToken(66112,"good sir");
    }

   if (nRace==RACIAL_TYPE_ELF) //Token 113=Drow name for PC's race
    {
     SetCustomToken(66113,"darthiir");
    }

   else if (nRace == RACIAL_TYPE_DWARF)
    {
     SetCustomToken(66113,"hargluk");
    }

   else if (nRace == RACIAL_TYPE_HALFLING)
    {
     SetCustomToken(66113,"sakphul");
    }

   else if (nRace==RACIAL_TYPE_GNOME)
    {
     SetCustomToken(66113,"yingil");
    }

   else if (nRace==RACIAL_TYPE_HALFELF)
    {
     SetCustomToken(66113,"tu'rilthiir");
    }

   else if (nRace==RACIAL_TYPE_HALFORC)
    {
     SetCustomToken(66113,"cretok");
    }

   else
    {
     SetCustomToken(66113,"rivvil");
    }


   if (!GetIsObjectValid(oNote))
    {
     CreateItemOnObject("rajarnote001",oPC);
    }

   if (GetIsObjectValid(oPlotjunkA))
    {
     DestroyObject(oPlotjunkA);
    }

   if (GetIsObjectValid(oPlotjunkB))
    {
     DestroyObject(oPlotjunkB);
    }

   if (GetIsObjectValid(oPlotjunkC))
    {
     DestroyObject(oPlotjunkC);
    }

   //Make sure PC is at least Level 4
   /*(nLevel == 1 && nGold < 250)
    GiveGoldToCreature(oPC,20000);

   if (nLevel < 4)
    SetXP(oPC,6000);*/

   //Prevent script from running again
   SetLocalInt(GetModule(),"STARTDONE",TRUE);
  }
}
