/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State167
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box167 : Fin 2 → JetChecker.Box := ![![⟨(-272041979983 : ℚ) / 144115188075855872, (2176335844275 : ℚ) / 1152921504606846976⟩, ⟨(-270999522263 : ℚ) / 288230376151711744, (1083998089141 : ℚ) / 1152921504606846976⟩, ⟨(-516191781293 : ℚ) / 1152921504606846976, (129047945325 : ℚ) / 288230376151711744⟩], ![⟨(-21036073944625 : ℚ) / 1152921504606846976, (21036073940057 : ℚ) / 1152921504606846976⟩, ⟨(-2897716627065 : ℚ) / 576460752303423488, (90553644595 : ℚ) / 18014398509481984⟩, ⟨(-2549234632039 : ℚ) / 1152921504606846976, (2549234632033 : ℚ) / 1152921504606846976⟩]]

def state167 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state167, box167⟩

end ABCFlow.Leg6Tangent.Q1
