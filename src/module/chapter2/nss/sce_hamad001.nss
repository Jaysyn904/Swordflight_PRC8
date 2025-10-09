#include "x0_inc_henai"
#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nGuard=GetLocalInt(GetModule(),"WATCHHQAREA");
 int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_fireorder");
 int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_radazal");
 int nJournalC=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmt");
 int nJournalD=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_evilarmy");
 int nTold=GetLocalInt(GetModule(),"HAMADTOLD1");
 int nOpen=GetLocalInt(GetModule(),"SLUMAREA");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oJumpA=GetObjectByTag("wp_hencastpt001");
 object oJumpB=GetObjectByTag("wp_dumppt001");
 //Penultimate quest stuff
 int nJournalE=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zefsword");
 object oZarA=GetObjectByTag("zarala001");
 object oZarB=GetObjectByTag("zarala002");
 object oJal=GetObjectByTag("jalar001");
 object oDoorA=GetObjectByTag("dr_zekar001");
 object oDoorB=GetObjectByTag("dr_zekar002");
 location lJumpA=GetLocation(GetObjectByTag("wp_zarpt001"));
 location lJumpB=GetLocation(GetObjectByTag("wp_hamadpt002"));
 //Final Quest stuff
 object oKadz=GetObjectByTag("kadzia001");
 object oGar=GetObjectByTag("garad001");
 object oSemu=GetObjectByTag("semu001");
 object oJumpC=GetObjectByTag("wp_talupt002");
 object oJumpD=GetObjectByTag("wp_snajpt002");
 object oJumpE=GetObjectByTag("wp_kadziapt001");
 object oJumpF=GetObjectByTag("wp_garadpt001");
 object oJumpG=GetObjectByTag("wp_semupt001");
 object oDoorC=GetObjectByTag("dr_galhadr101");
 object oDoorD=GetObjectByTag("dr_galhadr001");
 int nClass=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);
 object oZar=GetObjectByTag("zarala001");
 object oGuard=GetObjectByTag("galswrgrd101");
 object oSwordA=GetObjectByTag("specsword001");
 object oKal=GetObjectByTag("kalomas001");
 //object oJumpH=GetObjectByTag("wp_zefsword002");
 object oJumpI=GetObjectByTag("wp_kalspwn002");
 object oSwordB=GetItemPossessedBy(oKal,"zefsword001");

 if (nTalk < 1)
  {
   CreateItemOnObject("hamadletter001",oPC);
   AddJournalQuestEntry("j_galhadr",2,oPC);
   AddJournalQuestEntry("j_fireorder",1,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);

   if (nGuard==FALSE)
    {
     SetLocalInt(GetModule(),"WATCHHQAREA",TRUE);
     SendMessageToPC(oPC,"You now have access to the City Watch Headquarters Area.");
    }
  }

 else if (nJournalA==3 && nJournalB < 1 && nTold==1)
  {
   object oDoor=GetObjectByTag("dr_tyrt009");
   object oNote=GetObjectByTag("wp_tyrnote001");

   AddJournalQuestEntry("j_radazal",1,oPC);
   SetMapPinEnabled(oNote,1);
   SetLocked(oDoor,FALSE);

   if (nKhach==1)
    {
     SetLocalInt(oAgent,"REPORT",FALSE);
    }
  }

 else if (nJournalA==3 && nJournalC < 1 && nTold != 1)
  {
   AddJournalQuestEntry("j_ilmt",1,oPC);
   GiveGoldToCreature(oPC,500);

   if (nOpen <= 0)
    {
     SetLocalInt(GetModule(),"SLUMAREA",1);
     SendMessageToPC(oPC,"You now have access to the Slums area.");
    }

   if (nKhach==1)
    {
     SetLocalInt(oAgent,"REPORT",FALSE);
    }
  }

 else if (nJournalC==4 && nJournalD < 1)
  {
   AssignCommand(oSnaj,JumpToObject(oJumpB));
   SetLocalInt(oTalu,"PCTALK",2);
   AssignCommand(oTalu,JumpToObject(oJumpA));
   SetLocalInt(GetModule(),"GATEAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the City Gates area.");
   AddJournalQuestEntry("j_evilarmy",1,oPC);
   AddJournalQuestEntry("j_talu",1,oPC);

   if (nKhach==1)
    {
     SetLocalInt(oAgent,"REPORT",FALSE);
    }
  }

 else if (nTalk==3 && nJournalE < 1)
  {
   SetLocalInt(oJal,"PCTALK",4);
   DestroyObject(oZarB);
   AssignCommand(oZarA,JumpToLocation(lJumpA));
   AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
   AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
   SetLocked(oDoorA,TRUE);
   SetLocked(oDoorB,TRUE);
   SetLocalInt(GetModule(),"MAINQUEST",4);
   AddJournalQuestEntry("j_zefsword",1,oPC);
   ActionMoveAwayFromObject(oPC,TRUE);
   DelayCommand(3.0,JumpToLocation(lJumpB));

   if (nKhach==1)
    {
     SetLocalInt(oAgent,"PCTALK",5);
    }
  }

 else if (nTalk==4 && nJournalE < 2)
  {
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
     AssignCommand(oTalu,JumpToObject(oJumpC));
    }

   else
    {
     SetLocalInt(oMod,"TALUDEAD",TRUE);
    }

   if (!GetIsDead(oSnaj) && !GetHasEffect(EFFECT_TYPE_PETRIFY,oSnaj))
    {
     SetLocalInt(oSnaj,"PCTALK",7);
     AssignCommand(oSnaj,JumpToObject(oJumpD));
    }

   else
    {
     SetLocalInt(oMod,"SNAJAGHDEAD",TRUE);
    }

   DestroyObject(oGuard);
   AssignCommand(oKadz,JumpToObject(oJumpE));
   AssignCommand(oGar,JumpToObject(oJumpF));
   AssignCommand(oSemu,JumpToObject(oJumpG));
   DestroyObject(oSwordA);
   //AssignCommand(oSword,JumpToObject(oJumpH));
   AssignCommand(oKal,ActionEquipItem(oSwordB,INVENTORY_SLOT_RIGHTHAND));
   AssignCommand(oKal,ActionJumpToObject(oJumpI));
   SetMapPinEnabled(GetObjectByTag("wp_zefsword001"),0);
   AssignCommand(oDoorA,ActionCloseDoor(oDoorC));
   AssignCommand(oDoorB,ActionCloseDoor(oDoorD));
   SetLocked(oDoorC,TRUE);
   SetLocked(oDoorD,TRUE);
   CreateItemOnObject("swrgalkey001",oPC);
   CreateItemOnObject("nw_it_spdvscr701",oPC,3); //Greater Restoration Scrolls
   CreateItemOnObject("nw_it_spdvscr702",oPC,3); //Resurrection Scrolls
   CreateItemOnObject("nw_it_mpotion012",oPC,3); //Heal Potions
   GiveGoldToCreature(oPC,5000);

   if (nClass >= 1 && nGood==ALIGNMENT_GOOD && nLaw==ALIGNMENT_LAWFUL)
    {
     CreateItemOnObject("palrune002",oPC);
    }

   SetPlotFlag(oZar,FALSE);
   SetImmortal(oZar,FALSE);
   HireHench(oPC,oZar);
   SetLocalInt(oMod,"ZARALA",TRUE);

   AddJournalQuestEntry("j_zefsword",2,oPC);
  }
}
