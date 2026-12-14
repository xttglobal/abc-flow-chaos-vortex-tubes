/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-2112293 : ℚ) / 576460752303423488, (2112289 : ℚ) / 576460752303423488⟩, ⟨(-27969 : ℚ) / 9007199254740992, (447503 : ℚ) / 144115188075855872⟩, ⟨(-667305 : ℚ) / 576460752303423488, (333653 : ℚ) / 288230376151711744⟩], ![⟨(-27174013 : ℚ) / 576460752303423488, (13587007 : ℚ) / 288230376151711744⟩, ⟨(-45910045 : ℚ) / 1152921504606846976, (22955037 : ℚ) / 576460752303423488⟩, ⟨(-19639303 : ℚ) / 1152921504606846976, (19639303 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state22, box22⟩

end ABCFlow.Leg6Tangent.Q1
