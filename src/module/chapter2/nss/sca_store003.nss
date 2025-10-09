//Opens a store whose tage is stored on the merchant
//Also set conversation variable
#include "nw_i0_plot"

void main()
{
 string sStore=GetLocalString(OBJECT_SELF,"MYSTORE");
 object oStore=GetNearestObjectByTag(sStore);

 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if(GetObjectType(oStore) == OBJECT_TYPE_STORE)
   gplotAppraiseOpenStore(oStore, GetPCSpeaker());

 else
   ActionSpeakStringByStrRef(53090, TALKVOLUME_TALK);
}
