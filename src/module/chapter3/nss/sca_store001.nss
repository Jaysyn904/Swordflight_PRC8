//Opens a store whose tage is stored on the merchant
#include "nw_i0_plot"

void main()
{
 string sStore=GetLocalString(OBJECT_SELF,"MYSTORE");
 object oStore=GetNearestObjectByTag(sStore);
 int nDiscount=GetLocalInt(OBJECT_SELF,"DISCOUNT");

 if (nDiscount==TRUE && GetObjectType(oStore)==OBJECT_TYPE_STORE)
   gplotAppraiseOpenStore(oStore, GetPCSpeaker(),-5,5);

 else if(GetObjectType(oStore)==OBJECT_TYPE_STORE)
   gplotAppraiseOpenStore(oStore, GetPCSpeaker());

 else
   ActionSpeakStringByStrRef(53090, TALKVOLUME_TALK);
}
