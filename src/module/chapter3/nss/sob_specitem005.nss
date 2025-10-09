//Creates special loot customized for rangers or druids.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 int nRndA=d100(10)+d10(10)+Random(10);
 int nGold=777+nRndA;
 //string sTag=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC);
 
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC) 
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
				+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);

 if (nDone==TRUE)
  return;

 if (nRng >= 1)
  {
   CreateItemOnObject("rngarmor004");
   CreateItemOnObject("x2_it_spdvscr308",oSelf,3); //Cure Serious Wounds Scroll
  }

 if (nDrd >= 1)
  {
   CreateItemOnObject("stormrod001");
   CreateItemOnObject("x2_it_spdvscr801",oSelf,1); //Mass Heal
   CreateItemOnObject("x2_it_spdvscr802",oSelf,2); //Sunburst
   CreateItemOnObject("x2_it_spdvscr803",oSelf,4); //Bombardment
  }

 CreateItemOnObject("nw_it_gold001",oSelf,nGold);

 AddJournalQuestEntry("j_pirateC",2,oPC);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
