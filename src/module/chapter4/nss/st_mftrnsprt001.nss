#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oControl=GetNearestObjectByTag("pl_mfcontrol"+sID);
 string sSet=GetLocalString(oControl,"TRANSPORTSET");
 int nSet;
 location lJumpA=GetLocation(GetObjectByTag("wp_mfport001"));
 location lJumpB=GetLocation(GetObjectByTag("wp_mfport002"));
 location lJumpC=GetLocation(GetObjectByTag("wp_mfport003"));
 location lJumpD=GetLocation(GetObjectByTag("wp_mfport004"));
 location lJumpE=GetLocation(GetObjectByTag("wp_mfport005"));
 location lJumpF=GetLocation(GetObjectByTag("wp_mfport006"));
 location lJumpG=GetLocation(GetObjectByTag("wp_mfport007"));
 location lJumpH=GetLocation(GetObjectByTag("wp_mfport008"));
 //location lJumpI=GetLocation(GetObjectByTag("wp_mfport009"));
 //location lJumpJ=GetLocation(GetObjectByTag("wp_mfport010"));
 //location lJumpK=GetLocation(GetObjectByTag("wp_mfport011"));

 if (!GetIsPC(oPC))
  return;

 if (sSet=="123")
  {
   FullJump(oPC,lJumpA);
  }

 else if (sSet=="234")
  {
   FullJump(oPC,lJumpB);
  }

 else if (sSet=="345")
  {
   FullJump(oPC,lJumpC);
  }

 else if (sSet=="456")
  {
   FullJump(oPC,lJumpD);
  }

 else if (sSet=="567")
  {
   FullJump(oPC,lJumpE);
  }

 else if (sSet=="678")
  {
   FullJump(oPC,lJumpF);
  }

 else if (sSet=="789")
  {
   FullJump(oPC,lJumpG);
  }

 /*else if (sSet=="890")
  {
   FullJump(oPC,lJumpI);
  }

 else if (sSet=="901")
  {
   FullJump(oPC,lJumpJ);
  }

 else if (sSet=="012")
  {
   FullJump(oPC,lJumpK);
  }*/

 else
  {
   DelayCommand(3.0,FloatingTextStringOnCreature("This appears to be the default destination of the Transporter if no valid code for a  more specific destination has been set. From the nature of this place, it would seem that one is not intended to survive transporting randomly.",oPC));
   AssignCommand(oPC,JumpToLocation(lJumpH));
  }

 AssignCommand(oPC,PlaySound("as_mg_telepout1"));
 DelayCommand(3.0,AssignCommand(oPC,PlaySound("as_mg_telepin1")));
}
