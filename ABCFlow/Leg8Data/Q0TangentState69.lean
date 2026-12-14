/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-8304691613 : ℚ) / 576460752303423488, (8304691413 : ℚ) / 576460752303423488⟩, ⟨(-24116508611 : ℚ) / 1152921504606846976, (376820447 : ℚ) / 18014398509481984⟩, ⟨(-20671155223 : ℚ) / 1152921504606846976, (5167788805 : ℚ) / 288230376151711744⟩], ![⟨(-196445517139 : ℚ) / 1152921504606846976, (98222759717 : ℚ) / 576460752303423488⟩, ⟨(-88305689095 : ℚ) / 576460752303423488, (22076422275 : ℚ) / 144115188075855872⟩, ⟨(-18802512857 : ℚ) / 144115188075855872, (18802512857 : ℚ) / 144115188075855872⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state69, box69⟩

end ABCFlow.Leg8Tangent.Q0
