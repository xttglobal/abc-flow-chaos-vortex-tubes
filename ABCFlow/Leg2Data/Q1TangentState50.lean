/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-101351205 : ℚ) / 288230376151711744, (202702245 : ℚ) / 576460752303423488⟩, ⟨(-23108913 : ℚ) / 288230376151711744, (92435647 : ℚ) / 1152921504606846976⟩, ⟨(-80178769 : ℚ) / 1152921504606846976, (80178771 : ℚ) / 1152921504606846976⟩], ![⟨(-4464656247 : ℚ) / 144115188075855872, (17858624871 : ℚ) / 576460752303423488⟩, ⟨(-2139688291 : ℚ) / 1152921504606846976, (1069844143 : ℚ) / 576460752303423488⟩, ⟨(-333983787 : ℚ) / 288230376151711744, (1335935149 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state50, box50⟩

end ABCFlow.Leg2Tangent.Q1
