//Level-up Script for Module
//Primarily handles leveling up of henchmen and improvements of their equipment.

#include "s_library001"
#include "s_library002"
//#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCLevellingUp();
 object oBKcase=GetObjectByTag("pl_specbookcase001");
 object oTor=GetObjectByTag("toradak001");
 string sAname=GetAnimalCompanionName(oPC);
 string sFname=GetFamiliarName(oPC);
 int nRnd=d3();
 //int nPClevel=GetHitDice(oPC);

 LevelUpMyHenchman(oPC);

 SetNatureToken(oPC);
 SetClassToken(oPC);
 SetOddClass(oPC);
 SetCustomToken(66110,sAname);
 SetCustomToken(66111,sFname);

 SetLocalInt(oBKcase,"READDONE",FALSE);
 SetLocalInt(oTor,"PCTALK",1);

 if (nRnd < 3)
  {
   SetLocalInt(GetModule(),"TYRALTAR",FALSE);
   SetLocalInt(GetModule(),"SELUNEALTAR",FALSE);
   SetLocalInt(GetModule(),"SHARALTAR",FALSE);
   SetLocalInt(GetModule(),"AZUTHALTAR",FALSE);
  }
}
