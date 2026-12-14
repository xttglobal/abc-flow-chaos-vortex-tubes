/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-4836013557 : ℚ) / 72057594037927936, (38688108207 : ℚ) / 576460752303423488⟩, ⟨(-21504519627 : ℚ) / 576460752303423488, (43009039245 : ℚ) / 1152921504606846976⟩, ⟨(-61696881445 : ℚ) / 1152921504606846976, (61696881439 : ℚ) / 1152921504606846976⟩], ![⟨(-601372686739 : ℚ) / 1152921504606846976, (300686343283 : ℚ) / 576460752303423488⟩, ⟨(-39066218177 : ℚ) / 144115188075855872, (156264872705 : ℚ) / 576460752303423488⟩, ⟨(-446648032121 : ℚ) / 1152921504606846976, (111662008027 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state78, box78⟩

end ABCFlow.Leg8Tangent.Q2
