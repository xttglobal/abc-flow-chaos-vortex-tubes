/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-44735023411 : ℚ) / 288230376151711744, (89470046869 : ℚ) / 576460752303423488⟩, ⟨(-18146577237 : ℚ) / 288230376151711744, (18146577237 : ℚ) / 288230376151711744⟩, ⟨(-75588741497 : ℚ) / 1152921504606846976, (18897185375 : ℚ) / 288230376151711744⟩], ![⟨(-678765744535 : ℚ) / 576460752303423488, (1357531489701 : ℚ) / 1152921504606846976⟩, ⟨(-8201990689 : ℚ) / 18014398509481984, (524927404079 : ℚ) / 1152921504606846976⟩, ⟨(-272983871999 : ℚ) / 576460752303423488, (34122984001 : ℚ) / 72057594037927936⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state83, box83⟩

end ABCFlow.Leg8Tangent.Q1
