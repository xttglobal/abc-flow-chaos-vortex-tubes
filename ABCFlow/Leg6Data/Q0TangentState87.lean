/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-5535152911 : ℚ) / 1152921504606846976, (691894107 : ℚ) / 144115188075855872⟩, ⟨(-2810295887 : ℚ) / 576460752303423488, (5620591835 : ℚ) / 1152921504606846976⟩, ⟨(-1002362293 : ℚ) / 1152921504606846976, (125295285 : ℚ) / 144115188075855872⟩], ![⟨(-25821723525 : ℚ) / 288230376151711744, (51643447027 : ℚ) / 576460752303423488⟩, ⟨(-44896991941 : ℚ) / 576460752303423488, (89793983879 : ℚ) / 1152921504606846976⟩, ⟨(-16048950425 : ℚ) / 1152921504606846976, (16048950423 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state87, box87⟩

end ABCFlow.Leg6Tangent.Q0
