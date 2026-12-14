/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4791662331 : ℚ) / 1152921504606846976, (4791661143 : ℚ) / 1152921504606846976⟩, ⟨(-1227748327 : ℚ) / 576460752303423488, (2455496651 : ℚ) / 1152921504606846976⟩, ⟨(-1286511295 : ℚ) / 576460752303423488, (20101739 : ℚ) / 9007199254740992⟩], ![⟨(-40763349505 : ℚ) / 288230376151711744, (81526698587 : ℚ) / 576460752303423488⟩, ⟨(-6244791783 : ℚ) / 288230376151711744, (24979167129 : ℚ) / 1152921504606846976⟩, ⟨(-25683269093 : ℚ) / 1152921504606846976, (25683269093 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state60, box60⟩

end ABCFlow.Leg2Tangent.Q1
