/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-7728103 : ℚ) / 576460752303423488, (3864051 : ℚ) / 288230376151711744⟩, ⟨(-3313099 : ℚ) / 576460752303423488, (1656549 : ℚ) / 288230376151711744⟩, ⟨(-2425319 : ℚ) / 1152921504606846976, (2425319 : ℚ) / 1152921504606846976⟩], ![⟨(-1296694541 : ℚ) / 576460752303423488, (1296694547 : ℚ) / 576460752303423488⟩, ⟨(-930027165 : ℚ) / 1152921504606846976, (930027171 : ℚ) / 1152921504606846976⟩, ⟨(-220607859 : ℚ) / 1152921504606846976, (110303929 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state35, box35⟩

end ABCFlow.N0ReturnTangent.Q0
