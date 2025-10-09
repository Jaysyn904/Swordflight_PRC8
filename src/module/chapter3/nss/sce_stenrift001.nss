#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oMove=GetObjectByTag("wp_dr_stenrift012");
 object oDoor=GetObjectByTag("dr_stenrift011");
 object oAsn=GetObjectByTag("assasin007");
 object oDplA=GetObjectByTag("doppelganger101");
 object oDplB=GetObjectByTag("doppelganger102");
 object oDplC=GetObjectByTag("doppelganger103");

 if (nCount==1)
  {
   ActionMoveToObject(oMove);

   if (!GetIsOpen(oDoor))
    ActionOpenDoor(oDoor);

   DestroyObject(OBJECT_SELF,12.0); //9.0
  }

 else if (nCount==2)
  {
   AddJournalQuestEntry("j_perform",4,oPC);
   SetIsTemporaryEnemy(oPC,oAsn);
   SetIsTemporaryEnemy(OBJECT_SELF,oAsn);
   AssignCommand(oAsn,DetermineCombatRound(oPC));
   SetIsTemporaryEnemy(oPC,oDplA);
   SetIsTemporaryEnemy(OBJECT_SELF,oDplA);
   AssignCommand(oDplA,DetermineCombatRound(oPC));
   SetIsTemporaryEnemy(oPC,oDplB);
   SetIsTemporaryEnemy(OBJECT_SELF,oDplB);
   AssignCommand(oDplB,DetermineCombatRound(oPC));
   SetIsTemporaryEnemy(oPC,oDplC);
   SetIsTemporaryEnemy(OBJECT_SELF,oDplC);
   AssignCommand(oDplC,DetermineCombatRound(oPC));
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
