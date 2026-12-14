/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-26356551985 : ℚ) / 288230376151711744, (13178275925 : ℚ) / 144115188075855872⟩, ⟨(-46973150047 : ℚ) / 1152921504606846976, (23486575021 : ℚ) / 576460752303423488⟩, ⟨(-73240058409 : ℚ) / 1152921504606846976, (73240058401 : ℚ) / 1152921504606846976⟩], ![⟨(-403920923379 : ℚ) / 576460752303423488, (807841846567 : ℚ) / 1152921504606846976⟩, ⟨(-340767871817 : ℚ) / 1152921504606846976, (42595983977 : ℚ) / 144115188075855872⟩, ⟨(-132511168457 : ℚ) / 288230376151711744, (265022336907 : ℚ) / 576460752303423488⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state80, box80⟩

end ABCFlow.Leg8Tangent.Q2
