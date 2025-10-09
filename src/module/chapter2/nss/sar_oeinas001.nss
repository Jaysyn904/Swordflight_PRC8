#include "nw_i0_generic"

void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 //object oInas=GetObjectByTag("inas001");
 object oKalad=GetObjectByTag("kalad001");
 object oAide=GetObjectByTag("aide101");
 object oSpwnA=GetObjectByTag("wp_senkspwn102");
 object oSpwnB=GetObjectByTag("wp_senkspwn103");
 object oSpwnC=GetObjectByTag("wp_senkspwn104");
 object oSpwnD=GetObjectByTag("wp_senkspwn105");
 object oSpwnE=GetObjectByTag("wp_senkspwn106");
 object oSpwnF=GetObjectByTag("wp_senkspwn108");

 if (!GetIsPC(oPC))
  return;

 if (nQuest==6 && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee002",GetLocation(oSpwnA));
   CreateObject(OBJECT_TYPE_CREATURE,"vrock001",GetLocation(oSpwnB));
   CreateObject(OBJECT_TYPE_CREATURE,"vrock001",GetLocation(oSpwnC));
   CreateObject(OBJECT_TYPE_CREATURE,"quasit001",GetLocation(oSpwnD));
   CreateObject(OBJECT_TYPE_CREATURE,"quasit001",GetLocation(oSpwnE));
   CreateObject(OBJECT_TYPE_CREATURE,"quasit001",GetLocation(oSpwnF));
   DelayCommand(1.0,AssignCommand(oKalad,DetermineCombatRound()));
   DelayCommand(1.0,AssignCommand(oAide,DetermineCombatRound()));
   DelayCommand(3.0,FloatingTextStringOnCreature("You enter into a raging battle in what was once a quiet scholar's residence.",oPC));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
