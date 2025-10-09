#include "s_library002"

void main()
{
 object oGar=GetObjectByTag("garad001");
 object oPC=GetPCSpeaker();

 SetPlotFlag(oGar,FALSE);
 SetImmortal(oGar,FALSE);

 HireHench(oPC,oGar);
 SetLocalInt(OBJECT_SELF,"INITIALCONV",2);
}
