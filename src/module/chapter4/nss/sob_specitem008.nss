//Creates special loot customized for rangers, druids and barbarians.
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
 string sBrbItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nRndB=Random(3)+1;

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

	int nBrb = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_BATTLERAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_RUNESCARRED, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_FRE_BERSERKER, oPC)
				+GetLevelByClass(CLASS_TYPE_FROSTRAGER, oPC);
 
	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC);
 
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC) 
				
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

 if (nDrd >= 1)
  {
   if (nRndB==3)
    {
     CreateItemOnObject("stormrod001");
     CreateItemOnObject("iceberry001");
    }

   else if (nRndB==2)
    {
     CreateItemOnObject("wildwprod002");
     CreateItemOnObject("flameberry001");
    }

   else
    {
     CreateItemOnObject("stormrod001");
     CreateItemOnObject("wildwprod002");
    }

   CreateItemOnObject("x2_it_spdvscr801",oSelf,1); //Mass Heal
   CreateItemOnObject("x2_it_spdvscr802",oSelf,2); //Sunburst
   CreateItemOnObject("x2_it_spdvscr803",oSelf,3); //Bombardment
   CreateItemOnObject("vigrune001"); //Rune of Reinvigoration
  }

 else if (nRng >= 1)
  {
   CreateItemOnObject("wildwprod002");
   CreateItemOnObject("flameberry001");
   CreateItemOnObject("iceberry001");
   CreateItemOnObject("x2_it_spdvscr308",oSelf,2); //Cure Serious Wounds Scroll
  }

 else if (nBrb >= 1)
  {
   CreateItemOnObject(sBrbItem);
   CreateItemOnObject("curesevpot001",oSelf,nRndB+2);
   CreateItemOnObject("dthwardpot001",oSelf,nRndB);
   CreateItemOnObject("freedompot001",oSelf,nRndB);
   CreateItemOnObject("lmndblnkpot001",oSelf,nRndB);
  }

 CreateItemOnObject("nw_it_gold001",oSelf,nGold);

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
