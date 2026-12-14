/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-45085243 : ℚ) / 1152921504606846976, (11271309 : ℚ) / 288230376151711744⟩, ⟨(-18057299 : ℚ) / 576460752303423488, (36114589 : ℚ) / 1152921504606846976⟩, ⟨(-26894145 : ℚ) / 1152921504606846976, (13447071 : ℚ) / 576460752303423488⟩], ![⟨(-138584543 : ℚ) / 144115188075855872, (1108676347 : ℚ) / 1152921504606846976⟩, ⟨(-492068029 : ℚ) / 576460752303423488, (984136053 : ℚ) / 1152921504606846976⟩, ⟨(-389464627 : ℚ) / 576460752303423488, (389464627 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state33, box33⟩

end ABCFlow.Leg6Tangent.Q2
