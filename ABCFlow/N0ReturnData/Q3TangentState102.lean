/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-294352688609 : ℚ) / 576460752303423488, (588705378035 : ℚ) / 1152921504606846976⟩, ⟨(-183668854071 : ℚ) / 1152921504606846976, (183668854079 : ℚ) / 1152921504606846976⟩, ⟨(-76616640529 : ℚ) / 1152921504606846976, (4788540033 : ℚ) / 72057594037927936⟩], ![⟨(-2324507871891 : ℚ) / 576460752303423488, (4649015741203 : ℚ) / 1152921504606846976⟩, ⟨(-314948545309 : ℚ) / 288230376151711744, (78737136327 : ℚ) / 72057594037927936⟩, ⟨(-248084192203 : ℚ) / 576460752303423488, (496168384405 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state102, box102⟩

end ABCFlow.N0ReturnTangent.Q3
