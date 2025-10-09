#include "nw_i0_plot"

void main()
{
 object oPC=GetPCSpeaker();
 object oKal=GetObjectByTag("kalomas001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oJumpA=GetObjectByTag("wp_talupt001");
 object oJumpB=GetObjectByTag("wp_snajpt001");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 SetLocalInt(oKal,"PCTALK",2);
 AddJournalQuestEntry("j_seed",2,oPC);

 /*if (GetIsDead(oTalu))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oTalu);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oTalu)), oTalu);
   RemoveEffects(oTalu);
  }

 if (GetIsDead(oSnaj))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oSnaj);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oSnaj)), oSnaj);
   RemoveEffects(oSnaj);
  }*/

 DelayCommand(1.5,SetLocalInt(oTalu,"PCTALK",5));
 DelayCommand(1.5,SetLocalInt(oSnaj,"PCTALK",5));

 if (!GetIsDead(oTalu))
  AssignCommand(oTalu,JumpToObject(oJumpA));

 if (!GetIsDead(oSnaj))
  AssignCommand(oSnaj,JumpToObject(oJumpB));

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"PCTALK",4);
   SetLocalInt(oAgent,"REPORT",FALSE);
  }
}
