#include "x2_inc_switches"
#include "x0_i0_henchman"

int AbleToFight(object oHench)
{
 if (GetHasEffect(EFFECT_TYPE_CONFUSED, oHench) || GetHasEffect(EFFECT_TYPE_DOMINATED, oHench) ||
     GetHasEffect(EFFECT_TYPE_PETRIFY, oHench) || GetHasEffect(EFFECT_TYPE_PARALYZE, oHench)   ||
     GetHasEffect(EFFECT_TYPE_STUNNED, oHench) || GetHasEffect(EFFECT_TYPE_FRIGHTENED, oHench))
   {
    return FALSE;
   }

 return TRUE;
}

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   object oHenchA=GetObjectByTag("zarala001");
   object oHenchB=GetObjectByTag("barghun001");
   object oHenchC=GetObjectByTag("hrangarak001");
   object oHenchD=GetObjectByTag("gunkruzelle001");
   object oHenchE=GetObjectByTag("ishadin001");
   object oHenchF=GetObjectByTag("chelys001");
   object oHenchG=GetObjectByTag("snajagh001");
   object oHenchH=GetObjectByTag("talu001");
   object oHenchI=GetObjectByTag("zagash001");
   object oHenchJ=GetObjectByTag("jalar001");
   object oHenchK=GetObjectByTag("harax001");
   object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,oPC);

   PlaySound("as_cv_bell1");
   AssignCommand(oPC,SpeakString("Attack Now!"));

   if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchA) && GetLocalInt(oHenchA,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchA,ClearAllActions());
     AssignCommand(oHenchA,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchB) && GetLocalInt(oHenchB,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchB,ClearAllActions());
     AssignCommand(oHenchB,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchC) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchC) && GetLocalInt(oHenchC,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchC,ClearAllActions());
     AssignCommand(oHenchC,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchD) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchD) && GetLocalInt(oHenchD,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchD,ClearAllActions());
     AssignCommand(oHenchD,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchE) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchE) && GetLocalInt(oHenchE,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchE,ClearAllActions());
     AssignCommand(oHenchE,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchF) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchF) && GetLocalInt(oHenchF,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchF,ClearAllActions());
     AssignCommand(oHenchF,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchG) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchG) && GetLocalInt(oHenchG,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchG,ClearAllActions());
     AssignCommand(oHenchG,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchH) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchH) && GetLocalInt(oHenchH,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchH,ClearAllActions());
     AssignCommand(oHenchH,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchI) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchI) && GetLocalInt(oHenchI,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchI,ClearAllActions());
     AssignCommand(oHenchI,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchJ) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchJ) && GetLocalInt(oHenchJ,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchJ,ClearAllActions());
     AssignCommand(oHenchJ,ActionAttack(oFoe));
    }

   if (GetAssociateType(oHenchK) == ASSOCIATE_TYPE_HENCHMAN && AbleToFight(oHenchK) && GetLocalInt(oHenchK,"BUGLERESPOND")==1)
    {
     AssignCommand(oHenchK,ClearAllActions());
     AssignCommand(oHenchK,ActionAttack(oFoe));
    }
  }
}
