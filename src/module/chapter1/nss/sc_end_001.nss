#include "NW_I0_GENERIC"

void main()
{
    WalkWayPoints();
    ActionSit(GetNearestObjectByTag("Chair01",OBJECT_SELF));
}
