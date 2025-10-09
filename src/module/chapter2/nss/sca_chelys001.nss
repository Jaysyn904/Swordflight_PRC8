#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 //string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();
 object oKel=GetNearestObjectByTag("ishadin001");
 object oDoor=GetNearestObjectByTag("dr_slum023");
 object oArmor=GetItemPossessedBy(oSelf,"chelarmor001");
object oTrig=GetNearestObjectByTag("tg_chelspeak001");

 if (GetIsObjectValid(oDoor))
  {
   SetLocked(oDoor,FALSE);
  }

 DestroyObject(oTrig);
 SetPlotFlag(oKel,FALSE);
 SetImmortal(oKel,FALSE);
 AssignCommand(oKel,SetIsTemporaryEnemy(oPC));
 AssignCommand(oKel,SetIsDestroyable(FALSE,FALSE,FALSE));
 DelayCommand(1.0,AssignCommand(oKel,DetermineCombatRound()));
 SetLocalInt(oKel,"NORAISE",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);
 AddJournalQuestEntry("j_chelys",1,oPC);
 AddJournalQuestEntry("j_ilmtA",5,oPC);
 IPSafeAddItemProperty(oArmor,ItemPropertyACBonus(4));
 IPSafeAddItemProperty(oArmor,ItemPropertyRegeneration(2));

 HireHench(oPC);
}
