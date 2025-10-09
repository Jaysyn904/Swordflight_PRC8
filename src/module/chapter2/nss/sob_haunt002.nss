#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 int nRnd=Random(9)+1;
 object oJump;
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"SPEAKDONE");
 object oGhost=GetObjectByTag("hhghost001");

 if (nRnd==nID)
  {
   nRnd=nRnd+1;
  }

 if (nRnd > 9)
  {
   nRnd=Random(8)+1;
  }

 oJump=GetObjectByTag("wp_haunt00"+IntToString(nRnd));

 if (GetLocalInt(oGhost,"PCTALK") < 1)
  {
   SpeakString("You should speak to the ghost ahead before leaving.");
  }

 else
  {
   FullJump(oPC,GetLocation(oJump));

   if (nDone==FALSE)
    {
     DelayCommand(1.5,FloatingTextStringOnCreature("The stairs do not take you back to the same place from which you came!",oPC));
     SetLocalInt(GetArea(OBJECT_SELF),"SPEAKDONE",TRUE);
    }
  }
}
