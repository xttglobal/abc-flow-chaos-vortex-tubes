/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-22802191625 : ℚ) / 1152921504606846976, (22802191381 : ℚ) / 1152921504606846976⟩, ⟨(-3799412213 : ℚ) / 144115188075855872, (30395297693 : ℚ) / 1152921504606846976⟩, ⟨(-5805743163 : ℚ) / 288230376151711744, (11611486327 : ℚ) / 576460752303423488⟩], ![⟨(-237667449743 : ℚ) / 1152921504606846976, (237667449913 : ℚ) / 1152921504606846976⟩, ⟨(-256635004061 : ℚ) / 1152921504606846976, (128317502025 : ℚ) / 576460752303423488⟩, ⟨(-48704541003 : ℚ) / 288230376151711744, (97409082009 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state73, box73⟩

end ABCFlow.Leg2Tangent.Q0
