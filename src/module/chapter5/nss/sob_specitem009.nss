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
 int nRune=GetLocalInt(OBJECT_SELF,"NORUNE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nBrb=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
 int nDrd=GetLevelByClass(CLASS_TYPE_DRUID,oPC)+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);
 int nRng=GetLevelByClass(CLASS_TYPE_RANGER,oPC)+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);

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

   if (nRune==FALSE)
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

 if (GetHasFeat(FEAT_EPIC_WILD_SHAPE_UNDEAD,oPC))
  CreateItemOnObject("healundead001",oSelf,1);

 CreateItemOnObject("nw_it_gold001",oSelf,nGold);

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
