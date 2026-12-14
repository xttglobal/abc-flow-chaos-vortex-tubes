/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-83494341799 : ℚ) / 288230376151711744, (333977368823 : ℚ) / 1152921504606846976⟩, ⟨(-31088657851 : ℚ) / 576460752303423488, (62177315699 : ℚ) / 1152921504606846976⟩, ⟨(-36983158327 : ℚ) / 1152921504606846976, (36983158331 : ℚ) / 1152921504606846976⟩], ![⟨(-1562682531475 : ℚ) / 576460752303423488, (1562682532315 : ℚ) / 576460752303423488⟩, ⟨(-554322224703 : ℚ) / 1152921504606846976, (8661284761 : ℚ) / 18014398509481984⟩, ⟨(-164358925051 : ℚ) / 576460752303423488, (328717850103 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state90, box90⟩

end ABCFlow.Leg3Tangent.Q1
