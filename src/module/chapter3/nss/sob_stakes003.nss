//Create 1-3 Stakes & also generate medium level loot

#include "x0_i0_treasure"

void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 int nRnd=Random(3)+1;

 int nNumStakes=Random(3) + 1 ;
 int nCount;

 for(nCount=1; nCount <= nNumStakes; nCount++)
  {
   CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
  }

 CTG_CreateTreasure(TREASURE_TYPE_MED, GetLastOpener(), OBJECT_SELF);
}

