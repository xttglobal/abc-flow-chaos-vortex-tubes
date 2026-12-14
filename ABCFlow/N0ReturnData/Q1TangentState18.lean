/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-517289 : ℚ) / 1152921504606846976, (258645 : ℚ) / 576460752303423488⟩, ⟨(-50665 : ℚ) / 144115188075855872, (101331 : ℚ) / 288230376151711744⟩, ⟨(-108181 : ℚ) / 1152921504606846976, (108183 : ℚ) / 1152921504606846976⟩], ![⟨(-30164935 : ℚ) / 288230376151711744, (60329871 : ℚ) / 576460752303423488⟩, ⟨(-94589385 : ℚ) / 1152921504606846976, (94589387 : ℚ) / 1152921504606846976⟩, ⟨(-12398273 : ℚ) / 576460752303423488, (12398273 : ℚ) / 576460752303423488⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state18, box18⟩

end ABCFlow.N0ReturnTangent.Q1
