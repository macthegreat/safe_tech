import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/device.dart';
import '../models/engine_record.dart';

class ApiService {
  static const baseUrl =
      "https://www.gpspos.net/Interface/AppJson.asp";

  static Future<bool> login(String u, String p) async {
    final uri = Uri.parse(
        "$baseUrl?Cmd=Proc_Login&Data=N'$u',N'$p'&Field=");
    final res = await http.get(uri);
    final jsonData = json.decode(res.body);

    return jsonData["m_isResultOk"] == 1 &&
        jsonData["m_arrRecord"][0][0] == "1";
  }

  static Future<List<Device>> getDevices() async {
    final uri =
        Uri.parse("$baseUrl?Cmd=Proc_GetCarList&Field=");
    final res = await http.get(uri);
    final jsonData = json.decode(res.body);

    return jsonData["m_arrRecord"]
        .map<Device>((r) => Device.fromGpspos(r))
        .toList();
  }

  static Future<List<EngineRecord>> getEngineReport(
      String deviceId, int start, int end) async {
    final uri = Uri.parse(
        "$baseUrl?Cmd=Proc_GetRptACC&Data=N'$deviceId',N'$start',N'$end'&Field=");
    final res = await http.get(uri);
    final jsonData = json.decode(res.body);

    return jsonData["m_arrRecord"]
        .map<EngineRecord>((r) => EngineRecord.fromGpspos(r))
        .toList();
  }
}
