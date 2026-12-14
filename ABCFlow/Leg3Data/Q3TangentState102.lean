/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-485424623463 : ℚ) / 1152921504606846976, (485424624719 : ℚ) / 1152921504606846976⟩, ⟨(-35792435091 : ℚ) / 288230376151711744, (143169740379 : ℚ) / 1152921504606846976⟩, ⟨(-938853943 : ℚ) / 18014398509481984, (7510831543 : ℚ) / 144115188075855872⟩], ![⟨(-4445553045151 : ℚ) / 1152921504606846976, (4445553041919 : ℚ) / 1152921504606846976⟩, ⟨(-1136795724843 : ℚ) / 1152921504606846976, (1136795724863 : ℚ) / 1152921504606846976⟩, ⟨(-450537927309 : ℚ) / 1152921504606846976, (450537927297 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state102, box102⟩

end ABCFlow.Leg3Tangent.Q3
