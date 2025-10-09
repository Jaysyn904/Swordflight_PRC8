//Creates a Stake & also generate low level loot

#include "x0_i0_treasure"

void main()
{
 location lSelf=GetLocation(OBJECT_SELF);

 CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
 CTG_CreateTreasure(TREASURE_TYPE_LOW, GetLastOpener(), OBJECT_SELF);
}

