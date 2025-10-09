#include "x3_inc_horse"

void main()
{
 object oEnter=GetEnteringObject();
 string sTag=GetTag(oEnter);
 int nDone=GetLocalInt(oEnter,"RESPEAK");
 int nAsc=GetAssociateType(oEnter);
 //float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 //if (nDone==TRUE)
  //return;

 if (sTag=="zarala001" && nDone==FALSE)
  {
   AssignCommand(oEnter,DelayCommand(2.5,SpeakString("We return here...so much more peaceful than the place we left, isn't it?")));
   SetLocalInt(oEnter,"RESPEAK",TRUE);
  }

 else if (sTag=="garad001" || sTag=="gund001") //nAsc==ASSOCIATE_TYPE_HENCHMAN && !HorseGetIsAMount(oEnter) && sTag != "golemdf002" && nDone==FALSE)
  {
   if (nDone==FALSE)
    {
     AssignCommand(oEnter,DelayCommand(2.5,SpeakString("What is this place? How did we get here?")));
     SetLocalInt(oEnter,"RESPEAK",TRUE);
    }
  }
}
