//#include "NW_I0_GENERIC"
#include "s_library002"

void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nInit=GetLocalInt(OBJECT_SELF,"INITIALCONV");
 object oTal=GetObjectByTag("talsham001");
 object oMar=GetObjectByTag("maras001");
 object oVit=GetObjectByTag("vitiare001");
 int nGold=GetGold(oPC);
 object oGar=GetObjectByTag("garad001");
 object oIzad=GetObjectByTag("izado001");
 object oHelm=GetItemPossessedBy(oGar,"garadhelm001");
 int nXP=GetJournalQuestExperience("j_candlekeep");
 object oMoveA=GetObjectByTag("wp_nashkel003");
 object oMoveB=GetObjectByTag("wp_henchmerc002");
 location lMoveB=GetLocation(oMoveB);
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oNote=GetObjectByTag("wp_izado001");
 object oDoor=GetObjectByTag("dr_nashkel038");
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));

 if (fQuest==2.2)
  {
   SetMapPinEnabled(oNote,0);
   ActionMoveToObject(oMoveA,TRUE);
   DelayCommand(10.0,ClearAllActions());
   DelayCommand(10.1,JumpToLocation(lMoveB));
   SetLocalFloat(GetModule(),"MAINQUEST",2.3);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }

 if (nTalk==2 && fQuest < 1.3)
  {
   SetMapPinEnabled(oNote,1);
   AddJournalQuestEntry("j_candlekeep",4,oPC);
   SetLocalFloat(GetModule(),"MAINQUEST",1.3);
   SendMessageToPC(oPC,"You have reached Nashkel, met Izado there, dealt with some problems, and learned the next stage of your quest.");
   GiveXPToCreature(oPC,nXP/10);
  }

 else if (nTalk > 0)
  return;

 else if (nInit > 0)
  {
   if (GetTag(GetItemInSlot(INVENTORY_SLOT_HEAD,oGar)) != "garadhelm001")
     AssignCommand(oGar,ActionEquipItem(oHelm,INVENTORY_SLOT_HEAD));

   SetPlotFlag(oIzad,FALSE);
   SetPlotFlag(oTal,FALSE);
   SetIsTemporaryEnemy(oPC,oTal);
   SetIsTemporaryEnemy(oIzad,oTal);
   AssignCommand(oTal,DetermineCombatRound());
   SetLocalInt(oTal,"COMBAT",TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_candlekeep",3,oPC);
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));

   if (GetIsObjectValid(oAnimal))
    {
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,FALSE,oAnimal);
    }

 if (GetIsObjectValid(oFamiliar))
    {
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,FALSE,oFamiliar);
    }

   if (GetIsObjectValid(oDominated))
    {
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,FALSE,oDominated);
    }

   if (GetIsObjectValid(oSummoned))
    {
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,FALSE,oSummoned);
    }

   if (GetIsObjectValid(oZSummon))
    {
     SetAssociateState(NW_ASC_MODE_STAND_GROUND,FALSE,oZSummon);
    }

   if (nInit < 4)
    {
     AssignCommand(oMar,ActionMoveAwayFromObject(oPC,TRUE,15.0));
     DestroyObject(oMar,7.5);
    }

   if (nInit < 3)
    {
     SetLocalInt(GetModule(),"GOLDLOSS",nGold);
     TakeGoldFromCreature(nGold,oPC,TRUE);
     SetActionMode(oVit,ACTION_MODE_STEALTH,TRUE);
     AssignCommand(oVit,ActionMoveAwayFromObject(oPC,TRUE,15.0));
     DestroyObject(oVit,7.5);
     AddJournalQuestEntry("j_vitiare",1,oPC);
    }

   else if (nInit < 2)
    {
     SetPlotFlag(oGar,FALSE);
     SetImmortal(oGar,FALSE);
     HireHench(oPC,oGar);
     SetLocalFloat(GetModule(),"MAINQUEST",1.2);
    }

   SetLocalInt(OBJECT_SELF,"INITIALCONV",4);
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,ActionMoveToObject(oIzad,TRUE));
   AssignCommand(oPC,ActionStartConversation(oIzad));
  }
}
