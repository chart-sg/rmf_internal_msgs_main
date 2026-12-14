# State of one LiftSelectRequest, as an entry of a LiftSelectResponse
# published by the lift manager on lift_select_responses. Requesters should
# act only on the latest response.

# state_time records when the information in this message was generated
builtin_interfaces/Time state_time

# session_id of the LiftSelectRequest this state answers.
# Format: <fleet_name>/<robot_name>
string session_id

# The lift selected for this session. Empty when no lift is selected.
string lift_name

uint8 result
# No lift selected yet: the request is queued, or relayed to the lift group
# adapter and waiting for a lift.
uint8 RESULT_IDLE=0
# The lift in lift_name is selected. The requester may now head to the
# lift.
uint8 RESULT_PROCEED=1
# The request was dropped (for example, no lift found by lane parsing). It
# is listed in one response only and will not be retried; send a new
# request.
uint8 RESULT_FAILED=2
