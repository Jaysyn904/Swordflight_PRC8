#include "x3_inc_horse"

void main()
{
 object oEnter=GetEnteringObject();
 string sTag=GetTag(oEnter);
 int nDone=GetLocalInt(oEnter,"RESPEAK");
 int nAsc=GetAssociateType(oEnter);
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 //if (nDone==TRUE)
  //return;

 if (sTag=="zarala001")
  {
   if (fQuest==3.3)
    {
     AssignCommand(oEnter,DelayCommand(2.5,SpeakString("We need to get back to the ship at once, they'll need all the help we can give to fight that dragon!")));
    }

   if (fQuest==3.4)
    {
     AssignCommand(oEnter,DelayCommand(2.5,SpeakString("We need to get back at once, or who knows what that dragon will have waiting for us!")));
    }

   else if (nDone==FALSE)
    {
     AssignCommand(oEnter,DelayCommand(2.5,SpeakString("We return here...so much more peaceful than the place we left, isn't it?")));
     SetLocalInt(oEnter,"RESPEAK",TRUE);
    }
  }

 else if (nAsc==ASSOCIATE_TYPE_HENCHMAN && !HorseGetIsAMount(oEnter) && sTag != "golemdf002" && nDone==FALSE)
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("What is this place? How did we get here?")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }
}
