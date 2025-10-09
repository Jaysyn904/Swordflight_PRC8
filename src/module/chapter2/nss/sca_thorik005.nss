//Opens Thorik's special store
#include "nw_i0_plot"

void main()
{
 string sStore="store_weapon002";
 object oStore=GetNearestObjectByTag(sStore);

 if(GetObjectType(oStore) == OBJECT_TYPE_STORE)
   gplotAppraiseOpenStore(oStore, GetPCSpeaker());

 else
   ActionSpeakStringByStrRef(53090, TALKVOLUME_TALK);
}
