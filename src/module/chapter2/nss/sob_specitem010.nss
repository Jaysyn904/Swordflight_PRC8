#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nCount=GetLocalInt(GetModule(),"VIGCOUNT");

 if (nCount==0)
  {
   CreateItemOnObject("vigrune001");
   SetLocalInt(GetModule(),"VIGCOUNT",nCount+1);
  }
}
