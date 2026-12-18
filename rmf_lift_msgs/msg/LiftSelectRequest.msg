builtin_interfaces/Time request_time

# Must be <fleet_name>/<robot_name>: the same session_id the robot's fleet
# adapter uses in its LiftRequests. The fleet name orders requests by
# fleet_priority.
string session_id

uint8 request_type
# REQUEST_END_SESSION: cancel a request still queued in the lift manager;
# ignored once it has been relayed to the lift group adapter (the robot's
# LiftRequest END_SESSION ends it then). Never relayed.
uint8 REQUEST_END_SESSION=0
# AGV mode means that the doors are always open when the lift is stopped
# Human mode means that LiftDoorRequest messages must be used to open/close
# the doors explicitly, since they may "time out" and close automatically.
uint8 REQUEST_AGV_MODE=1
uint8 REQUEST_HUMAN_MODE=2

# The floor where the requester boards the lift.
# Must be one of the values returned in a LiftState.
string origin_floor

# The floor the requester wants to travel to.
# Must be one of the values returned in a LiftState.
string next_floor

# The lift waiting zone on origin_floor where the requester waits (from the
# zone manager). The lift manager fills an empty chosen_lifts with the lifts
# of this zone's group (the lifts this zone leads straight to on the nav
# graph, with no other zone in between),
# and named lifts must be among them. Required: empty or unknown, and the
# request is dropped. Floors are matched against the nav graph level names,
# which must equal the LiftState floor names.
string zone_name

# True if this request should be served ahead of non-priority requests.
bool priority

# Names of the candidate lifts that may serve this request.
# From the zone manager (adapter_lift_select_requests):
#   Empty array - requester accepts any lift; the lift manager fills it
#   with the lifts of zone_name's group found by lane parsing
#   Single array element - requester requests the particular lift only
#   Two or more elements - selection is done within these lifts
#   Named lifts must all be among the lifts of zone_name's group,
#   otherwise the request is dropped. Duplicates are removed.
# From the lift manager to the lift group adapter (lift_select_requests),
# never empty:
#   Single array element - only this lift may be reserved
#   Two or more elements - the lift group adapter selects one of them
string[] chosen_lifts
