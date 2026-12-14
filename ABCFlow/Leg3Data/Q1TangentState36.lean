/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-527555 : ℚ) / 36028797018963968, (16881807 : ℚ) / 1152921504606846976⟩, ⟨(-3271573 : ℚ) / 576460752303423488, (6543143 : ℚ) / 1152921504606846976⟩, ⟨(-324669 : ℚ) / 144115188075855872, (324669 : ℚ) / 144115188075855872⟩], ![⟨(-3140695167 : ℚ) / 1152921504606846976, (1570347605 : ℚ) / 576460752303423488⟩, ⟨(-245140249 : ℚ) / 288230376151711744, (245140251 : ℚ) / 288230376151711744⟩, ⟨(-61481799 : ℚ) / 288230376151711744, (122963597 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state36, box36⟩

end ABCFlow.Leg3Tangent.Q1
