#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_sewerjump202");

 FullJump(oPC,GetLocation(oJump));
}
