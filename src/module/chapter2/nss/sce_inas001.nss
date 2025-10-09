#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nGend=GetGender(oPC);
 string sNameA;
 string sNameB=RandomName(NAME_LAST_HUMAN);

 if (nGend==GENDER_FEMALE)
  {
   sNameA=RandomName(NAME_FIRST_HUMAN_FEMALE);
  }

 else
  {
   sNameA=RandomName(NAME_FIRST_GENERIC_MALE);
  }

 SetCustomToken(301,sNameA);
 SetCustomToken(302,sNameB);
 SetCustomToken(303,GetName(oPC));

 WalkWayPoints();
}
