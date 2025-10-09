#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));

 if (GetLocalInt(OBJECT_SELF,"WARDDONE")==TRUE)
  FullJump(oPC,lDest);

 else
  SpeakString("A field of magical force prevents you from going forward. Perhaps the strange machinery nearby offers a way past it.");
}
