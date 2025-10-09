//#include "s_library001"
#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oKal=GetObjectByTag("kalomas001");
 object oAzg=GetObjectByTag("azghulkar001");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_LAVA,0.9);
 DelayCommand(1.5,AssignCommand(oPC,ActionMoveToObject(oKal,TRUE)));
 DelayCommand(1.5,AssignCommand(oPC,ActionStartConversation(oKal)));
 DelayCommand(1.5,AssignCommand(oAzg,SpeakString("I see my first victims have arrived.")));
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
