/// Installation-scoped attribution, without a users/authentication module.
class LocalCommandContext {
  const LocalCommandContext({required this.deviceId, required this.operatorId});
  final String deviceId, operatorId;
}
