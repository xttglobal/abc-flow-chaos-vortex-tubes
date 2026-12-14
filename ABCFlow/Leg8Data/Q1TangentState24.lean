/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-372781 : ℚ) / 288230376151711744, (1491127 : ℚ) / 1152921504606846976⟩, ⟨(-1194757 : ℚ) / 1152921504606846976, (298689 : ℚ) / 288230376151711744⟩, ⟨(-228033 : ℚ) / 1152921504606846976, (228033 : ℚ) / 1152921504606846976⟩], ![⟨(-315024797 : ℚ) / 1152921504606846976, (157512401 : ℚ) / 576460752303423488⟩, ⟨(-252118017 : ℚ) / 1152921504606846976, (126059011 : ℚ) / 576460752303423488⟩, ⟨(-21978411 : ℚ) / 576460752303423488, (43956821 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state24, box24⟩

end ABCFlow.Leg8Tangent.Q1
