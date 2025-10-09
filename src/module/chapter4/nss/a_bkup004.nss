//Backup if I undo changes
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
void main ()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();


   object oHenchA=GetObjectByTag("zarala001");
   object oHenchB=GetObjectByTag("schnella001");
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
   }
}
