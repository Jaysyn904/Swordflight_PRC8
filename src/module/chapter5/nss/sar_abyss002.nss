#include "s_library001"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oChestA=GetObjectByTag("pl_yngochest013");
 object oChestB=GetObjectByTag("pl_yngochest014");
 object oChestC=GetObjectByTag("pl_yngochest015");
 int nRnd=d2();

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   MakeIndestructible(oChestA);

   if (nRnd==1)
    {
     CreateItemOnObject("roguestone001",oChestB);
     CreateItemOnObject("nw_it_gem006",oChestB,2);
     CreateItemOnObject("nw_it_gem012",oChestC,2);
     CreateItemOnObject("nw_it_gem005",oChestC,3);
    }

   else
    {
     CreateItemOnObject("roguestone001",oChestC);
     CreateItemOnObject("nw_it_gem006",oChestC,2);
     CreateItemOnObject("nw_it_gem012",oChestB,2);
     CreateItemOnObject("nw_it_gem005",oChestB,3);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
