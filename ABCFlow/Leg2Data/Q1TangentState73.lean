/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-5719795503 : ℚ) / 288230376151711744, (11439590773 : ℚ) / 576460752303423488⟩, ⟨(-3817361643 : ℚ) / 144115188075855872, (30538893135 : ℚ) / 1152921504606846976⟩, ⟨(-11667309321 : ℚ) / 576460752303423488, (11667309323 : ℚ) / 576460752303423488⟩], ![⟨(-238670976207 : ℚ) / 1152921504606846976, (59667743969 : ℚ) / 288230376151711744⟩, ⟨(-258161494237 : ℚ) / 1152921504606846976, (129080747115 : ℚ) / 576460752303423488⟩, ⟨(-195997787955 : ℚ) / 1152921504606846976, (195997787957 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state73, box73⟩

end ABCFlow.Leg2Tangent.Q1
