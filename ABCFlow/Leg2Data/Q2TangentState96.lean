/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-635192280349 : ℚ) / 1152921504606846976, (79399035491 : ℚ) / 144115188075855872⟩, ⟨(-9201434405 : ℚ) / 144115188075855872, (73611475229 : ℚ) / 1152921504606846976⟩, ⟨(-13709236367 : ℚ) / 288230376151711744, (27418472737 : ℚ) / 576460752303423488⟩], ![⟨(-5535043504253 : ℚ) / 1152921504606846976, (2767521752029 : ℚ) / 576460752303423488⟩, ⟨(-595856141249 : ℚ) / 1152921504606846976, (595856141255 : ℚ) / 1152921504606846976⟩, ⟨(-435977414957 : ℚ) / 1152921504606846976, (435977414953 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state96, box96⟩

end ABCFlow.Leg2Tangent.Q2
