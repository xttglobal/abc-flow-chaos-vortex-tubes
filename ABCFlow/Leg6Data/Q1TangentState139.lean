/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State139
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box139 : Fin 2 → JetChecker.Box := ![![⟨(-526015230397 : ℚ) / 1152921504606846976, (526015231991 : ℚ) / 1152921504606846976⟩, ⟨(-144405654317 : ℚ) / 1152921504606846976, (144405654447 : ℚ) / 1152921504606846976⟩, ⟨(-186343174921 : ℚ) / 1152921504606846976, (186343174929 : ℚ) / 1152921504606846976⟩], ![⟨(-6087491440223 : ℚ) / 1152921504606846976, (3043745719285 : ℚ) / 576460752303423488⟩, ⟨(-1045158081117 : ℚ) / 1152921504606846976, (130644760129 : ℚ) / 144115188075855872⟩, ⟨(-18291655191 : ℚ) / 18014398509481984, (1170665932217 : ℚ) / 1152921504606846976⟩]]

def state139 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state139, box139⟩

end ABCFlow.Leg6Tangent.Q1
