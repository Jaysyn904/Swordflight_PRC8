#include "prc_inc_racial"

void main()
{
 object oPC=GetEnteringObject();
 object oKob=GetObjectByTag("kobold101");
 object oMove=GetObjectByTag("wp_kobmove001");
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

 else
  sID="human";

 if (GetIsObjectValid(oKob) && !GetIsDead(oKob) && !GetIsEnemy(oKob,oPC))
  {
   AssignCommand(oKob,SpeakString("Yip! Strange "+sID+" comes. Must tell chief."));
   AssignCommand(oKob,ActionMoveToObject(oMove,TRUE));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
