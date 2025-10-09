#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 int nClass=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);
 object oZar=GetObjectByTag("zarala001");
 object oMod=GetModule();
 //int nInfluence=GetLocalInt(oMod,"ZARINFLUENCE");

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
 //AdjustAlignment(oZar,ALIGNMENT_GOOD,nInfluence);
 HireHench(oPC,oZar);
 SetLocalInt(oMod,"ZARALA",TRUE);
}
