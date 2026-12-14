/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIScaledAffineBlock3

import ABCFlow.KAMCoreIIAffineEvent

import ABCFlow.KAMExactTwistOrientation

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 6000000

set_option linter.unusedSimpArgs false

set_option linter.unusedTactic false

set_option linter.unreachableTactic false

noncomputable section

namespace ABCFlow.KAM.CoreIIAffineNormalized

open CoreIIAffine CoreIIAffineScaled CoreIIAffineEvent ExactCanonicalTwist

def G (x : Fin dimension → ℝ) : Fin 6 → ℝ := ![v1111 x, v1112 x, v1113 x, v1114 x, v1115 x, v1116 x]

def J (x : Fin dimension → ℝ) : Packet := ⟨![![v1107 x, v1128 x], ![v1129 x, v1110 x]], ![![v1167 x, v1169 x], ![v1174 x, v1176 x], ![v1177 x, v361 x]], ![![v1302 x, v1304 x], ![v1326 x, v1328 x], ![v1342 x, v1344 x], ![v1347 x, v1106 x]]⟩

def Z (x : Fin dimension → ℝ) : ℂ := ⟨v1117 x, v1118 x⟩

theorem canonical_A (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).A = (J x).A := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v1119, v1128, v1129, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_H (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).H = (J x).H := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v1119, v1121, v1123, v1124, v1128, v1130, v1132, v1134, v1135, v1136, v1143, v1144, v1145, v1146, v1147, v1148, v1149, v1150, v1151, v1152, v1153, v1154, v1155, v1156, v1157, v1158, v1159, v1160, v1161, v1162, v1163, v1164, v1165, v1166, v1167, v1168, v1169, v1170, v1171, v1172, v1173, v1174, v1175, v1176, v1177, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_K (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).K = (J x).K := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v1119, v1121, v1122, v1123, v1124, v1125, v1126, v1127, v1128, v1130, v1131, v1132, v1133, v1134, v1135, v1137, v1138, v1139, v1140, v1141, v1142, v1143, v1144, v1145, v1146, v1147, v1148, v1149, v1150, v1151, v1152, v1153, v1154, v1155, v1158, v1159, v1163, v1164, v1165, v1166, v1167, v1168, v1169, v1170, v1171, v1172, v1173, v1174, v1175, v1176, v1178, v1179, v1180, v1181, v1182, v1183, v1184, v1185, v1186, v1187, v1188, v1189, v1190, v1191, v1192, v1193, v1194, v1195, v1196, v1197, v1198, v1199, v1200, v1201, v1202, v1203, v1204, v1205, v1206, v1207, v1208, v1209, v1210, v1211, v1212, v1213, v1214, v1215, v1216, v1217, v1218, v1219, v1220, v1221, v1222, v1223, v1224, v1225, v1226, v1227, v1228, v1229, v1230, v1231, v1232, v1233, v1234, v1235, v1236, v1237, v1238, v1239, v1240, v1241, v1242, v1243, v1244, v1245, v1246, v1247, v1248, v1249, v1250, v1251, v1252, v1253, v1254, v1255, v1256, v1257, v1258, v1259, v1260, v1261, v1262, v1263, v1264, v1265, v1266, v1267, v1268, v1269, v1270, v1271, v1272, v1273, v1274, v1275, v1276, v1277, v1278, v1279, v1280, v1281, v1282, v1283, v1284, v1285, v1286, v1287, v1288, v1289, v1290, v1291, v1292, v1293, v1294, v1295, v1296, v1297, v1298, v1299, v1300, v1301, v1302, v1303, v1304, v1305, v1306, v1307, v1308, v1309, v1310, v1311, v1312, v1313, v1314, v1315, v1316, v1317, v1318, v1319, v1320, v1321, v1322, v1323, v1324, v1325, v1326, v1327, v1328, v1329, v1330, v1331, v1332, v1333, v1334, v1335, v1336, v1337, v1338, v1339, v1340, v1341, v1342, v1343, v1344, v1345, v1346, v1347, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_eq (x : Fin dimension → ℝ) : canonical (G x) (P x) = J x := by
  cases h : canonical (G x) (P x)
  cases k : J x
  have hA := canonical_A x
  have hH := canonical_H x
  have hK := canonical_K x
  simp only [h,k] at hA hH hK
  cases hA; cases hH; cases hK
  rfl

def U (x : Fin dimension → ℝ) : Plane := ![v29 x, v1348 x]

def V (x : Fin dimension → ℝ) : Plane := ![v1349 x, v1351 x]

theorem U_eq (x : Fin dimension → ℝ) : p (Z x) = U x := by
  ext i
  fin_cases i <;> simp [U,p,q,J,Z,v29, v1348, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

theorem V_eq (x : Fin dimension → ℝ) : q ((J x).A 1 0) ((J x).A 1 1) (Z x) = V x := by
  ext i
  fin_cases i <;> simp [V,p,q,J,Z,v1349, v1350, v1351, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def hv0 (x : Fin dimension → ℝ) : Plane := ![v1353 x, v1354 x]

theorem hv0_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (U x) (U x) = hv0 x := by
  ext i
  fin_cases i <;> simp [hv0,hessianEval,J,U,V,v1352, v1353, v1354, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def h0 (x : Fin dimension → ℝ) : ℂ := ⟨v1357 x, v1358 x⟩

theorem h0_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv0 x) = h0 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv0,h0,v1350, v1351, v1355, v1356, v1357, v1358, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def hv1 (x : Fin dimension → ℝ) : Plane := ![v1365 x, v1366 x]

theorem hv1_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (U x) (V x) = hv1 x := by
  ext i
  fin_cases i <;> simp [hv1,hessianEval,J,U,V,v1359, v1360, v1361, v1362, v1363, v1364, v1365, v1366, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def h1 (x : Fin dimension → ℝ) : ℂ := ⟨v1369 x, v1370 x⟩

theorem h1_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv1 x) = h1 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv1,h1,v1350, v1351, v1367, v1368, v1369, v1370, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def hv2 (x : Fin dimension → ℝ) : Plane := ![v1384 x, v1385 x]

theorem hv2_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (V x) (V x) = hv2 x := by
  ext i
  fin_cases i <;> simp [hv2,hessianEval,J,U,V,v1371, v1372, v1373, v1374, v1375, v1376, v1377, v1378, v1379, v1380, v1381, v1382, v1383, v1384, v1385, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def h2 (x : Fin dimension → ℝ) : ℂ := ⟨v1388 x, v1389 x⟩

theorem h2_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv2 x) = h2 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv2,h2,v1350, v1351, v1386, v1387, v1388, v1389, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def kv0 (x : Fin dimension → ℝ) : Plane := ![v1391 x, v1392 x]

theorem kv0_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (U x) (U x) = kv0 x := by
  ext i
  fin_cases i <;> simp [kv0,cubicEval,J,U,V,v1352, v1390, v1391, v1392, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def k0 (x : Fin dimension → ℝ) : ℂ := ⟨v1395 x, v1396 x⟩

theorem k0_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv0 x) = k0 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv0,k0,v1350, v1351, v1393, v1394, v1395, v1396, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def kv1 (x : Fin dimension → ℝ) : Plane := ![v1403 x, v1404 x]

theorem kv1_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (U x) (V x) = kv1 x := by
  ext i
  fin_cases i <;> simp [kv1,cubicEval,J,U,V,v1352, v1397, v1398, v1399, v1400, v1401, v1402, v1403, v1404, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def k1 (x : Fin dimension → ℝ) : ℂ := ⟨v1407 x, v1408 x⟩

theorem k1_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv1 x) = k1 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv1,k1,v1350, v1351, v1405, v1406, v1407, v1408, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def kv2 (x : Fin dimension → ℝ) : Plane := ![v1422 x, v1423 x]

theorem kv2_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (V x) (V x) = kv2 x := by
  ext i
  fin_cases i <;> simp [kv2,cubicEval,J,U,V,v1359, v1362, v1409, v1410, v1411, v1412, v1413, v1414, v1415, v1416, v1417, v1418, v1419, v1420, v1421, v1422, v1423, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def k2 (x : Fin dimension → ℝ) : ℂ := ⟨v1426 x, v1427 x⟩

theorem k2_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv2 x) = k2 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv2,k2,v1350, v1351, v1424, v1425, v1426, v1427, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def kv3 (x : Fin dimension → ℝ) : Plane := ![v1452 x, v1453 x]

theorem kv3_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (V x) (V x) (V x) = kv3 x := by
  ext i
  fin_cases i <;> simp [kv3,cubicEval,J,U,V,v1371, v1374, v1375, v1381, v1428, v1429, v1430, v1431, v1432, v1433, v1434, v1435, v1436, v1437, v1438, v1439, v1440, v1441, v1442, v1443, v1444, v1445, v1446, v1447, v1448, v1449, v1450, v1451, v1452, v1453, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def k3 (x : Fin dimension → ℝ) : ℂ := ⟨v1456 x, v1457 x⟩

theorem k3_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv3 x) = k3 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv3,k3,v1350, v1351, v1454, v1455, v1456, v1457, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

def Inputs (x : Fin dimension → ℝ) : Fin 3 → ℂ := ![⟨v1470 x, v1471 x⟩, ⟨v1476 x, v1477 x⟩, ⟨v1491 x, v1492 x⟩]

theorem inputs_eq (x : Fin dimension → ℝ) :
    assemble ![h0 x,h1 x,h2 x] ![k0 x,k1 x,k2 x,k3 x] = Inputs x := by
  ext j
  fin_cases j <;> apply Complex.ext <;>
    simp [assemble,Inputs,h0,h1,h2,k0,k1,k2,k3,v1306, v1458, v1459, v1460, v1461, v1462, v1463, v1464, v1465, v1466, v1467, v1468, v1469, v1470, v1471, v1472, v1473, v1474, v1475, v1476, v1477, v1478, v1479, v1480, v1481, v1482, v1483, v1484, v1485, v1486, v1487, v1488, v1489, v1490, v1491, v1492, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580,Complex.ext_iff] <;> ring <;> simp

theorem finish_inputs_eq (x : Fin dimension → ℝ) : (finish (J x) (Z x)).inputs = Inputs x := by
  simp only [finish,U_eq,V_eq,hv0_eq,hv1_eq,hv2_eq,kv0_eq,kv1_eq,kv2_eq,kv3_eq,h0_eq,h1_eq,h2_eq,k0_eq,k1_eq,k2_eq,k3_eq,inputs_eq]

theorem sig_eq (x : Fin dimension → ℝ) : (finish (J x) (Z x)).sigma = v1493 x := by
  simp [finish,J,Z,Complex.normSq_apply,pow_succ,v1349,v1493,v29,v30,v32,v35,v38,v42,v46,v49,v1120,v1288,v1306,v1458,v1478,v1531,v1548,v1550,v1553,v1556,v1559,v1562,v1565,v1568,v1571,v1574,v1577,v1580] <;> ring <;> simp

theorem g1_eq (x : Fin dimension → ℝ) : Complex.normSq (Z x-1) = v1510 x := by
  simp [J,Z,Complex.normSq_apply,pow_succ,v35,v1495,v1508,v1509,v1510,v29,v30,v32,v35,v38,v42,v46,v49,v1120,v1288,v1306,v1458,v1478,v1531,v1548,v1550,v1553,v1556,v1559,v1562,v1565,v1568,v1571,v1574,v1577,v1580] <;> ring <;> simp

theorem g3_eq (x : Fin dimension → ℝ) : Complex.normSq ((Z x)^3-1) = v1514 x := by
  simp [J,Z,Complex.normSq_apply,pow_succ,v35,v1494,v1495,v1496,v1497,v1498,v1499,v1500,v1501,v1502,v1503,v1504,v1505,v1506,v1507,v1511,v1512,v1513,v1514,v29,v30,v32,v35,v38,v42,v46,v49,v1120,v1288,v1306,v1458,v1478,v1531,v1548,v1550,v1553,v1556,v1559,v1562,v1565,v1568,v1571,v1574,v1577,v1580] <;> ring <;> simp

theorem numerator_eq (x : Fin dimension → ℝ) :
    (finish (J x) (Z x)).numerator = v1541 x := by
  change NormalForm.scaledTwistNumerator (finish (J x) (Z x)).sigma (Z x)
    ((finish (J x) (Z x)).inputs 0) ((finish (J x) (Z x)).inputs 1)
    ((finish (J x) (Z x)).inputs 2) = _
  rw [finish_inputs_eq,sig_eq]
  simp only [NormalForm.scaledTwistNumerator]
  simp only [g1_eq,g3_eq]
  simp [Inputs,Z,Complex.normSq_apply,pow_succ,v1306, v1348, v1494, v1495, v1496, v1497, v1498, v1499, v1500, v1505, v1506, v1507, v1515, v1516, v1517, v1518, v1519, v1520, v1525, v1526, v1527, v1528, v1529, v1530, v1531, v1532, v1533, v1534, v1535, v1536, v1537, v1538, v1539, v1540, v1541, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580] <;> ring <;> simp

theorem ratio_eq (x : Fin dimension → ℝ) :
    (evaluate (G x) (P x) (Z x)).ratio = v1547 x := by
  change (finish (canonical (G x) (P x)) (Z x)).ratio = _
  rw [canonical_eq]
  change (finish (J x) (Z x)).numerator /
    ((finish (J x) (Z x)).sigma^3*(Complex.normSq (Z x-1)*Complex.normSq ((Z x)^3-1))) = _
  rw [numerator_eq,sig_eq,g1_eq,g3_eq]
  simp [v1542, v1543, v1544, v1545, v1546, v1547, v29, v30, v32, v35, v38, v42, v46, v49, v1120, v1288, v1306, v1458, v1478, v1531, v1548, v1550, v1553, v1556, v1559, v1562, v1565, v1568, v1571, v1574, v1577, v1580,div_eq_mul_inv,pow_succ] <;> ring <;> simp

end ABCFlow.KAM.CoreIIAffineNormalized

