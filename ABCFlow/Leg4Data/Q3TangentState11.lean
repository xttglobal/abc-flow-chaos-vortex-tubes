/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-66053 : ℚ) / 576460752303423488, (132109 : ℚ) / 1152921504606846976⟩, ⟨(-104409 : ℚ) / 1152921504606846976, (104403 : ℚ) / 1152921504606846976⟩, ⟨(-18821 : ℚ) / 288230376151711744, (75283 : ℚ) / 1152921504606846976⟩], ![⟨(-37938381 : ℚ) / 1152921504606846976, (37938383 : ℚ) / 1152921504606846976⟩, ⟨(-3762635 : ℚ) / 144115188075855872, (3762635 : ℚ) / 144115188075855872⟩, ⟨(-2721301 : ℚ) / 144115188075855872, (10885205 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state11, box11⟩

end ABCFlow.Leg4Tangent.Q3
