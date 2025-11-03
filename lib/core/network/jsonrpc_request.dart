class JsonRpcRequest {
  final String method;
  final Map<String, dynamic> params;
  final int id;
  final String version;

  JsonRpcRequest({required this.method, required this.params, this.id = 1, this.version = '2.0'});

  Map<String, dynamic> toJson() {
    return {'jsonrpc': version, 'method': method, 'params': params, 'id': id};
  }
}
