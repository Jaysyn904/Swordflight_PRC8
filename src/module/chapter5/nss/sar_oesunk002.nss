#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 object oFragA=GetObjectByTag("frago001");
 object oFragB=GetObjectByTag("wp_frago003");
 location lFrag=GetLocation(oFragB);
 object oVit=GetObjectByTag("vitiare002");
 int nFragC=GetGold(oFragA);

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (!GetIsDead(oFragA))
   {
    SetPlotFlag(oFragA,FALSE);
    AssignCommand(oFragA,JumpToLocation(lFrag));

    if (nFragC > 100)
     TakeGoldFromCreature(nFragC/2,oFragA,TRUE);
   }

 SetCutsceneMode(oPC);
 DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oVit,TRUE)));
 DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oVit)));
 DelayCommand(5.0,SetCutsceneMode(oPC,FALSE));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
