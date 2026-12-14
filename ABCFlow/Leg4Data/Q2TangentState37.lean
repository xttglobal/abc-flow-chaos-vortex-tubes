/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-19497 : ℚ) / 1125899906842624, (19964933 : ℚ) / 1152921504606846976⟩, ⟨(-3508105 : ℚ) / 576460752303423488, (1754051 : ℚ) / 288230376151711744⟩, ⟨(-1510249 : ℚ) / 576460752303423488, (3020497 : ℚ) / 1152921504606846976⟩], ![⟨(-3781319251 : ℚ) / 1152921504606846976, (945329815 : ℚ) / 288230376151711744⟩, ⟨(-128227799 : ℚ) / 144115188075855872, (1025822387 : ℚ) / 1152921504606846976⟩, ⟨(-136251021 : ℚ) / 576460752303423488, (272502041 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state37, box37⟩

end ABCFlow.Leg4Tangent.Q2
