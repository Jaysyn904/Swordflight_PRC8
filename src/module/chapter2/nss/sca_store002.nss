//Opens a store, the tag for which has been placed as a local string on the appropriate merchant.
//Also adjusts prices favorably.
#include "nw_i0_plot"

void main()
{
 string sStore=GetLocalString(OBJECT_SELF,"MYSTORE");
 object oStore=GetNearestObjectByTag(sStore);

 if(GetObjectType(oStore) == OBJECT_TYPE_STORE)
   gplotAppraiseOpenStore(oStore, GetPCSpeaker(),-5,5);

 else
   ActionSpeakStringByStrRef(53090, TALKVOLUME_TALK);
}
