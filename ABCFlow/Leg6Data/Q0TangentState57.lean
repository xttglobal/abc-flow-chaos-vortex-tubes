/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-9986013 : ℚ) / 9007199254740992, (639104803 : ℚ) / 576460752303423488⟩, ⟨(-35557199 : ℚ) / 576460752303423488, (35557199 : ℚ) / 576460752303423488⟩, ⟨(-73067509 : ℚ) / 1152921504606846976, (4566719 : ℚ) / 72057594037927936⟩], ![⟨(-38634909073 : ℚ) / 1152921504606846976, (19317454501 : ℚ) / 576460752303423488⟩, ⟨(-2066931139 : ℚ) / 1152921504606846976, (2066931133 : ℚ) / 1152921504606846976⟩, ⟨(-2166843219 : ℚ) / 1152921504606846976, (2166843213 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state57, box57⟩

end ABCFlow.Leg6Tangent.Q0
