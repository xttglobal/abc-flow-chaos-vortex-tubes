/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-777818099135 : ℚ) / 1152921504606846976, (777818097963 : ℚ) / 1152921504606846976⟩, ⟨(-138673596859 : ℚ) / 1152921504606846976, (2166774951 : ℚ) / 18014398509481984⟩, ⟨(-40133373307 : ℚ) / 576460752303423488, (80266746611 : ℚ) / 1152921504606846976⟩], ![⟨(-2873177356437 : ℚ) / 576460752303423488, (1436588679813 : ℚ) / 288230376151711744⟩, ⟨(-905403410175 : ℚ) / 1152921504606846976, (905403410175 : ℚ) / 1152921504606846976⟩, ⟨(-124675211551 : ℚ) / 288230376151711744, (498700846205 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state100, box100⟩

end ABCFlow.Leg8Tangent.Q0
