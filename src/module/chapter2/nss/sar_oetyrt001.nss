#include "s_library001"

void main()
{
 object oPC=GetEnteringObject();
 object oDoorA=GetObjectByTag("dr_tyrt007");
 object oDoorB=GetObjectByTag("dr_tyrt008");
 int nSet=GetLocalInt(OBJECT_SELF,"DOORSET");

 if (!GetIsPC(oPC))
  return;

 if (nSet==FALSE)
  {
   MakeIndestructible(oDoorA);
   MakeIndestructible(oDoorB);

   SetLocalInt(OBJECT_SELF,"DOORSET",TRUE);
  }
}
