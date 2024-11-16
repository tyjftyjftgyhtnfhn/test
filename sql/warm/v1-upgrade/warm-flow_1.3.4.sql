update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalAssignmentListener', 'deflistener.DefAssignmentListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalCreateListener', 'deflistener.DefCreateListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalFinishListener', 'deflistener.DefFinishListener');
update flow_definition set listener_path = REPLACE(listener_path, 'GlobalListener.GlobalStartListener', 'deflistener.DefStartListener');
