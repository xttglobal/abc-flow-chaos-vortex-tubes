/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-2953647 : ℚ) / 1152921504606846976, (1476821 : ℚ) / 576460752303423488⟩, ⟨(-2804175 : ℚ) / 1152921504606846976, (350521 : ℚ) / 144115188075855872⟩, ⟨(-949421 : ℚ) / 1152921504606846976, (474711 : ℚ) / 576460752303423488⟩], ![⟨(-36477283 : ℚ) / 1152921504606846976, (18238641 : ℚ) / 576460752303423488⟩, ⟨(-34356939 : ℚ) / 1152921504606846976, (17178483 : ℚ) / 576460752303423488⟩, ⟨(-1657099 : ℚ) / 144115188075855872, (13256791 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state21, box21⟩

end ABCFlow.Leg6Tangent.Q1
