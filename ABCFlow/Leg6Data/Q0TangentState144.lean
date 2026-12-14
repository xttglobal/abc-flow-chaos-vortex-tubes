/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State144
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box144 : Fin 2 → JetChecker.Box := ![![⟨(-1067043016377 : ℚ) / 1152921504606846976, (1067043019343 : ℚ) / 1152921504606846976⟩, ⟨(-127058206437 : ℚ) / 576460752303423488, (254116412983 : ℚ) / 1152921504606846976⟩, ⟨(-24356931909 : ℚ) / 144115188075855872, (97427727641 : ℚ) / 576460752303423488⟩], ![⟨(-11516944985437 : ℚ) / 1152921504606846976, (11516944984913 : ℚ) / 1152921504606846976⟩, ⟨(-1688687942951 : ℚ) / 1152921504606846976, (844343971473 : ℚ) / 576460752303423488⟩, ⟨(-1221775077375 : ℚ) / 1152921504606846976, (305443769343 : ℚ) / 288230376151711744⟩]]

def state144 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state144, box144⟩

end ABCFlow.Leg6Tangent.Q0
