/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-3292584767 : ℚ) / 1152921504606846976, (411573083 : ℚ) / 144115188075855872⟩, ⟨(-813010793 : ℚ) / 576460752303423488, (813010795 : ℚ) / 576460752303423488⟩, ⟨(-320466417 : ℚ) / 288230376151711744, (1281865667 : ℚ) / 1152921504606846976⟩], ![⟨(-17057859397 : ℚ) / 288230376151711744, (68231437619 : ℚ) / 1152921504606846976⟩, ⟨(-12961605035 : ℚ) / 576460752303423488, (25923210067 : ℚ) / 1152921504606846976⟩, ⟨(-20456183413 : ℚ) / 1152921504606846976, (2557022927 : ℚ) / 144115188075855872⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state79, box79⟩

end ABCFlow.Leg6Tangent.Q3
