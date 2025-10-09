#include "NW_I0_GENERIC"
#include "x0_inc_henai"

void main()
{
 object oPC=GetPCSpeaker();
 object oTal=GetObjectByTag("talsham001");
 object oGar=GetObjectByTag("garad001");
 object oHelm=GetItemPossessedBy(oGar,"garadhelm001");
 object oIzad=GetObjectByTag("izado001");
 object oDoor=GetObjectByTag("dr_nashkel038");
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));

 if (GetTag(GetItemInSlot(INVENTORY_SLOT_HEAD,oGar)) != "garadhelm001")
  AssignCommand(oGar,ActionEquipItem(oHelm,INVENTORY_SLOT_HEAD));

 SetPlotFlag(oIzad,FALSE);
 SetPlotFlag(oTal,FALSE);
 SetIsTemporaryEnemy(oPC,oTal);
 SetIsTemporaryEnemy(oIzad,oTal);
 AssignCommand(oTal,DetermineCombatRound());
 SetLocalInt(oTal,"COMBAT",TRUE);

 AddJournalQuestEntry("j_candlekeep",3,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalFloat(GetModule(),"MAINQUEST",1.2);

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
}
