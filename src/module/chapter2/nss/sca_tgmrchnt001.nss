//#include "nw_i0_plot"

void main()
{
 object oStore=GetNearestObjectByTag("store_assassin001");

 if (GetLocalInt(OBJECT_SELF,"PCTALK")==1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 if(GetObjectType(oStore) == OBJECT_TYPE_STORE)
  {
   //No appraise check in this case
   OpenStore(oStore, GetPCSpeaker());
  }

 else
   ActionSpeakStringByStrRef(53090, TALKVOLUME_TALK);
}
