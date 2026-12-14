/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-264737 : ℚ) / 1152921504606846976, (264741 : ℚ) / 1152921504606846976⟩, ⟨(-92287 : ℚ) / 576460752303423488, (184571 : ℚ) / 1152921504606846976⟩, ⟨(-46685 : ℚ) / 576460752303423488, (46685 : ℚ) / 576460752303423488⟩], ![⟨(-35908081 : ℚ) / 576460752303423488, (35908081 : ℚ) / 576460752303423488⟩, ⟨(-50202183 : ℚ) / 1152921504606846976, (25101093 : ℚ) / 576460752303423488⟩, ⟨(-3180933 : ℚ) / 144115188075855872, (25447469 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state14, box14⟩

end ABCFlow.Leg3Tangent.Q0
