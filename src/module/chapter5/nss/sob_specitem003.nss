#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 int nFeatA=GetHasFeat(FEAT_QUICK_TO_MASTER,oPC);
 int nFeatB=GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC);
 int nFeatC=GetHasFeat(FEAT_STONECUNNING,oPC);
 int nFeatD=GetHasFeat(FEAT_GOOD_AIM,oPC);
 int nFeatE=GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nFeatA==FALSE && nFeatB==FALSE && nFeatC==FALSE && nFeatD==FALSE && nFeatE==FALSE) //Check if PC is a Half-orc by process of elimination
  CreateItemOnObject("orcarmor005");

 else
  CreateItemOnObject("masterplate005");

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
