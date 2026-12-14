/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2962037677873 : ℚ) / 1152921504606846976, (2962037677967 : ℚ) / 1152921504606846976⟩, ⟨(-252662123985 : ℚ) / 288230376151711744, (1010648495939 : ℚ) / 1152921504606846976⟩, ⟨(-175023924407 : ℚ) / 576460752303423488, (350047848817 : ℚ) / 1152921504606846976⟩], ![⟨(-10109089695935 : ℚ) / 576460752303423488, (5054544848027 : ℚ) / 288230376151711744⟩, ⟨(-3373477771929 : ℚ) / 576460752303423488, (6746955543841 : ℚ) / 1152921504606846976⟩, ⟨(-143617498401 : ℚ) / 72057594037927936, (2297879974401 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state123, box123⟩

end ABCFlow.Leg4Tangent.Q2
