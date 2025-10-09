#include "nw_i0_plot"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_kaltrap001");
 location lJump=GetLocation(oJump);
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 int nTalu=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_talu");
 int nSnaj=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_snajagh");
 object oHome=GetObjectByTag("wp_hencastpt001");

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

 AssignCommand(oPC,JumpToLocation(lJump));

 if (nTalu==1 && !GetIsDead(oTalu))
  {
   DelayCommand(1.0,SetLocalInt(oTalu,"PCTALK",3));
   DelayCommand(1.5,AssignCommand(oTalu,JumpToObject(oHome)));
  }

 else if (nTalu==2 && !GetIsDead(oTalu))
  {
   DelayCommand(1.0,SetLocalInt(oTalu,"PCTALK",4));
   DelayCommand(1.5,AssignCommand(oTalu,JumpToObject(oHome)));
  }

 if (nSnaj==1 && !GetIsDead(oSnaj))
  {
   DelayCommand(1.0,SetLocalInt(oSnaj,"PCTALK",3));
   DelayCommand(1.5,AssignCommand(oSnaj,JumpToObject(oHome)));
  }

 else if (nSnaj==2 && !GetIsDead(oSnaj))
  {
   DelayCommand(1.0,SetLocalInt(oSnaj,"PCTALK",4));
   DelayCommand(1.5,AssignCommand(oSnaj,JumpToObject(oHome)));
  }
}
