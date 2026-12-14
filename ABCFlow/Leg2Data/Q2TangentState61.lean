/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5965125849 : ℚ) / 1152921504606846976, (5965127845 : ℚ) / 1152921504606846976⟩, ⟨(-3145035365 : ℚ) / 1152921504606846976, (1572517683 : ℚ) / 576460752303423488⟩, ⟨(-3699180437 : ℚ) / 1152921504606846976, (3699180439 : ℚ) / 1152921504606846976⟩], ![⟨(-89441701155 : ℚ) / 576460752303423488, (89441701109 : ℚ) / 576460752303423488⟩, ⟨(-15427946851 : ℚ) / 576460752303423488, (30855893703 : ℚ) / 1152921504606846976⟩, ⟨(-8912863341 : ℚ) / 288230376151711744, (17825726681 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state61, box61⟩

end ABCFlow.Leg2Tangent.Q2
