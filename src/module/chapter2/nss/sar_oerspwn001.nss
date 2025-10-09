#include "x3_inc_horse"

void main()
{
 object oEnter=GetEnteringObject();
 string sTag=GetTag(oEnter);
 int nDone=GetLocalInt(oEnter,"RESPEAK");
 int nAsc=GetAssociateType(oEnter);

 if (nDone==TRUE)
  return;

 if (sTag=="zarala001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("We return here...so much more peaceful than the place we left, isn't it?")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="ishadin001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("Escape to the Plane of Air, is it? It seems you have unexpected resources at your disposal.")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="chelys001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("So...you can't be killed? Nice trick. No wonder you've accomplished so much.")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="zagash001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("You have brought us to the Plane of Air? You command powerful magic. Though not so great as mine, of course.")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="talu001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("Isn't this the Plane of Air? How did we get here?")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="snajagh001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("*Snarl* What happened? I sense powerful magic at work. *Growl*")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="gunkruzelle001")
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("You are not easily slain, it seems. We are most fortunate to have you as an ally rather than an enemy.")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (nAsc==ASSOCIATE_TYPE_HENCHMAN && !HorseGetIsAMount(oEnter))
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("What is this place? How did we get here?")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }
}
