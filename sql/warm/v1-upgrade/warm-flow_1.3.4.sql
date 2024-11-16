update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalAssignmentListener', 'listener.DefAssignmentListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalCreateListener', 'listener.DefCreateListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalFinishListener', 'listener.DefFinishListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalStartListener', 'listener.DefStartListener');
