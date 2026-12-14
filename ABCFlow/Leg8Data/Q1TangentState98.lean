/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-839990224269 : ℚ) / 1152921504606846976, (839990224623 : ℚ) / 1152921504606846976⟩, ⟨(-109665011107 : ℚ) / 1152921504606846976, (54832505553 : ℚ) / 576460752303423488⟩, ⟨(-9606969259 : ℚ) / 144115188075855872, (38427877037 : ℚ) / 576460752303423488⟩], ![⟨(-6253340711761 : ℚ) / 1152921504606846976, (3126670357063 : ℚ) / 576460752303423488⟩, ⟨(-740294843297 : ℚ) / 1152921504606846976, (370147421641 : ℚ) / 576460752303423488⟩, ⟨(-125549294583 : ℚ) / 288230376151711744, (502197178339 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state98, box98⟩

end ABCFlow.Leg8Tangent.Q1
