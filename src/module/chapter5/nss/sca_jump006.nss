#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 object oStone=GetItemPossessedBy(oPC,"roguestone001");
 int nStack=GetItemStackSize(oStone);
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);

 if (oStone==OBJECT_INVALID)
  {
   SpeakString("Rogue Stone required.");
   ActionPauseConversation();
  }

 else
  {
   if (nStack==1)
    DestroyObject(oStone);

   else
    SetItemStackSize(oStone,nStack-1);

   FullJump(oPC,lDest);
  }
}
