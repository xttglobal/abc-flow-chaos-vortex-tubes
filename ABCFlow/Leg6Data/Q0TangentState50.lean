/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-56258837 : ℚ) / 144115188075855872, (112517669 : ℚ) / 288230376151711744⟩, ⟨(-14157587 : ℚ) / 288230376151711744, (14157587 : ℚ) / 288230376151711744⟩, ⟨(-142743453 : ℚ) / 1152921504606846976, (71371721 : ℚ) / 576460752303423488⟩], ![⟨(-13613861141 : ℚ) / 1152921504606846976, (53179145 : ℚ) / 4503599627370496⟩, ⟨(-860642035 : ℚ) / 576460752303423488, (53790127 : ℚ) / 36028797018963968⟩, ⟨(-4428035869 : ℚ) / 1152921504606846976, (4428035855 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state50, box50⟩

end ABCFlow.Leg6Tangent.Q0
