/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1379223 : ℚ) / 1152921504606846976, (1379225 : ℚ) / 1152921504606846976⟩, ⟨(-1090129 : ℚ) / 1152921504606846976, (545063 : ℚ) / 576460752303423488⟩, ⟨(-211053 : ℚ) / 1152921504606846976, (52763 : ℚ) / 288230376151711744⟩], ![⟨(-375709821 : ℚ) / 1152921504606846976, (187854913 : ℚ) / 576460752303423488⟩, ⟨(-36966121 : ℚ) / 144115188075855872, (295728965 : ℚ) / 1152921504606846976⟩, ⟨(-25516341 : ℚ) / 576460752303423488, (25516341 : ℚ) / 576460752303423488⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state25, box25⟩

end ABCFlow.Leg4Tangent.Q2
