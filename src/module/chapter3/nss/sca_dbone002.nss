#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oGhost=GetObjectByTag("dwarfghost101");
 int nXP=GetJournalQuestExperience("j_dghost");
 int nReward=(nXP/16)+d6();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 //AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 GiveXPToCreature(oPC,nReward);

 if (GetTag(OBJECT_SELF)=="pl_dwarfbone101" && GetIsObjectValid(oGhost) && !GetIsDead(oGhost))
  {
   AssignCommand(oGhost,SpeakString("Defiler! What are you doing?"));
   SetIsTemporaryEnemy(oPC,oGhost);
   AssignCommand(oGhost,DetermineCombatRound());
  }

 DestroyObject(OBJECT_SELF,1.0);
}
