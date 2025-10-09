#include "x0_inc_henai"

void main()
{
 object oPC=GetPCSpeaker();
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oKadz=GetObjectByTag("kadzia001");
 object oGar=GetObjectByTag("garad001");
 object oSemu=GetObjectByTag("semu001");
 object oJumpA=GetObjectByTag("wp_talupt002");
 object oJumpB=GetObjectByTag("wp_snajpt002");
 object oJumpC=GetObjectByTag("wp_kadziapt001");
 object oJumpD=GetObjectByTag("wp_garadpt001");
 object oJumpE=GetObjectByTag("wp_semupt001");
 object oDoorA=GetObjectByTag("dr_galhadr101");
 object oDoorB=GetObjectByTag("dr_galhadr001");
 object oGuard=GetObjectByTag("galswrgrd101");
 object oSwordA=GetObjectByTag("specsword001");
 object oKal=GetObjectByTag("kalomas001");
 //object oJumpF=GetObjectByTag("wp_zefsword002");
 object oJumpG=GetObjectByTag("wp_kalspwn002");
 object oSwordB=GetItemPossessedBy(oKal,"zefsword001");

 SetLocalInt(oKadz,"PCTALK",2);
 SetLocalInt(oGar,"PCTALK",3);
 SetPlotFlag(oGar,FALSE);
 SetLocalInt(oSemu,"PCTALK",2);
 SetLocalInt(oKal,"PCTALK",6);
 DestroyObject(oGuard);
 //ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oGuard);

 if (!GetIsDead(oTalu) && !GetHasEffect(EFFECT_TYPE_PETRIFY,oTalu))
  {
   SetLocalInt(oTalu,"PCTALK",7);
   AssignCommand(oTalu,JumpToObject(oJumpA));
  }

 else
  {
   SetLocalInt(GetModule(),"TALUDEAD",1);
  }

 if (!GetIsDead(oSnaj) && !GetHasEffect(EFFECT_TYPE_PETRIFY,oSnaj))
  {
   SetLocalInt(oSnaj,"PCTALK",7);
   AssignCommand(oSnaj,JumpToObject(oJumpB));
  }

 else
  {
   SetLocalInt(GetModule(),"SNAJAGHDEAD",1);
  }

 DestroyObject(oGuard);
 AssignCommand(oKadz,JumpToObject(oJumpC));
 AssignCommand(oGar,JumpToObject(oJumpD));
 AssignCommand(oSemu,JumpToObject(oJumpE));
 DestroyObject(oSwordA);
 //AssignCommand(oSword,JumpToObject(oJumpF));
 AssignCommand(oKal,ActionEquipItem(oSwordB,INVENTORY_SLOT_RIGHTHAND));
 AssignCommand(oKal,ActionJumpToObject(oJumpG));
 SetMapPinEnabled(GetObjectByTag("wp_zefsword001"),0);
 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 CreateItemOnObject("swrgalkey001",oPC);
 //SetLocalInt(OBJECT_SELF,"PCTALK",4);

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_anvil") >= 1)
  AddJournalQuestEntry("j_anvil",2,oPC);

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach")==1)
  AddJournalQuestEntry("j_khach",3,oPC);
}
