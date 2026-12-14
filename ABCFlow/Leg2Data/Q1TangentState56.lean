/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-905707327 : ℚ) / 576460752303423488, (1811413849 : ℚ) / 1152921504606846976⟩, ⟨(-704345327 : ℚ) / 1152921504606846976, (704345323 : ℚ) / 1152921504606846976⟩, ⟨(-573350929 : ℚ) / 1152921504606846976, (286675465 : ℚ) / 576460752303423488⟩], ![⟨(-48165564277 : ℚ) / 576460752303423488, (48165563991 : ℚ) / 576460752303423488⟩, ⟨(-8400792207 : ℚ) / 1152921504606846976, (2100198051 : ℚ) / 288230376151711744⟩, ⟨(-798097007 : ℚ) / 144115188075855872, (6384776057 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state56, box56⟩

end ABCFlow.Leg2Tangent.Q1
