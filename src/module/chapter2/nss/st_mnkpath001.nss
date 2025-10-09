#include "prc_inc_racial"

void main()
{
 object oPC=GetEnteringObject();
 object oCmnr=GetObjectByTag("mnkcmnr101");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRace=MyPRCGetRacialType(oPC);
 string sID;

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (nRace==RACIAL_TYPE_HALFORC)
   sID="half-orc";

 else if (nRace==RACIAL_TYPE_HALFELF)
   sID="half-elf";

 else if (nRace==RACIAL_TYPE_ELF)
   sID="elf";

 else if (nRace==RACIAL_TYPE_HALFLING)
   sID="halfling";

 else if (nRace==RACIAL_TYPE_DWARF)
   sID="dwarf";

 else if (nRace==RACIAL_TYPE_GNOME)
   sID="gnome";

 else if (GetGender(oPC)==GENDER_FEMALE)
  sID="woman";

 else
  sID="man";

 if (GetIsObjectValid(oCmnr) && !GetIsDead(oCmnr))
  {
   AssignCommand(oCmnr,SpeakString("Hey, look! There's a crazy "+sID+" running around in the desert"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
