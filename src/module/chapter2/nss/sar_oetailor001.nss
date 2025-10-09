#include "s_library001"

void main()
{
 object oPC=GetEnteringObject();
 object oDoorA=GetObjectByTag("dr_tailor003");
 object oDoorB=GetObjectByTag("dr_tailor004");
 object oDoorC=GetObjectByTag("dr_tailor005");
 object oDoorD=GetObjectByTag("dr_tailor006");
 int nSet=GetLocalInt(OBJECT_SELF,"DOORSET");

 if (!GetIsPC(oPC))
  return;

 if (nSet==FALSE)
  {
   MakeIndestructible(oDoorA);
   MakeIndestructible(oDoorB);
   MakeIndestructible(oDoorC);
   MakeIndestructible(oDoorD);

   SetLocalInt(OBJECT_SELF,"DOORSET",TRUE);
  }
}
