# Published by the lift manager on lift_select_responses whenever the list
# below changes. Requesters should act only on the latest response.

# response_time records when this response was generated
builtin_interfaces/Time response_time

# Select requests in the lift manager, from being served to waiting:
# 1. The request being served (PROCEED once a lift is selected, else IDLE).
#    It drops off once its robot has entered the lift.
# 2. Requests dropped since the previous response (FAILED), listed once.
# 3. Waiting requests, in the order they will be served (IDLE).
LiftSelectState[] states
