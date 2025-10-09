#include "prc_inc_racial"	

void main()
{
 object oPC=GetLastUsedBy();
 object oChair=OBJECT_SELF;
 object oZar=GetNearestObjectByTag("zarala001");
 int nGen=GetGender(oPC);
 int nRace=MyPRCGetRacialType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 float fDist=GetDistanceBetween(oZar,OBJECT_SELF);

 if (!GetIsObjectValid(GetSittingCreature(oChair)) && GetIsPC(oPC))
  {
   AssignCommand(oPC,ActionSit(oChair));

   if (nDone==FALSE && !GetIsDead(oZar) && fDist <= 15.0)
    {
     if (nRace==RACIAL_TYPE_GNOME)
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Heh-heh. Sorry, it's a bit funny to see a little gnome like you in that huge chair.")));
      }

     else if (nRace==RACIAL_TYPE_HALFLING)
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Heh-heh. Sorry, it's a bit funny to see a little halfling like you in that huge chair.")));
      }

     else if (nRace==RACIAL_TYPE_DWARF)
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Heh-heh. Sorry, it's a bit funny to see a short dwarf like you in that huge chair.")));
      }

     else if (nGen==GENDER_FEMALE)
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Nice throne. So are you the new queen of these caves?")));
      }

     else
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Nice throne. So are you the new king of these caves?")));
      }

     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
    }
  }
}
