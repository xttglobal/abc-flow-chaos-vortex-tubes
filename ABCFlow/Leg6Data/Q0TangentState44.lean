/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-182654467 : ℚ) / 1152921504606846976, (182654461 : ℚ) / 1152921504606846976⟩, ⟨(-7838233 : ℚ) / 144115188075855872, (62705865 : ℚ) / 1152921504606846976⟩, ⟨(-97766069 : ℚ) / 1152921504606846976, (48883031 : ℚ) / 576460752303423488⟩], ![⟨(-5412310773 : ℚ) / 1152921504606846976, (5412310765 : ℚ) / 1152921504606846976⟩, ⟨(-941217937 : ℚ) / 576460752303423488, (1882435865 : ℚ) / 1152921504606846976⟩, ⟨(-3035636283 : ℚ) / 1152921504606846976, (758909069 : ℚ) / 288230376151711744⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state44, box44⟩

end ABCFlow.Leg6Tangent.Q0
