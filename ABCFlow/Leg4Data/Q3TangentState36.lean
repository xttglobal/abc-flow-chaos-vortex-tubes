/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-15858895 : ℚ) / 1152921504606846976, (7929409 : ℚ) / 576460752303423488⟩, ⟨(-3072363 : ℚ) / 576460752303423488, (6144685 : ℚ) / 1152921504606846976⟩, ⟨(-608851 : ℚ) / 288230376151711744, (2435403 : ℚ) / 1152921504606846976⟩], ![⟨(-1566578207 : ℚ) / 576460752303423488, (3133156467 : ℚ) / 1152921504606846976⟩, ⟨(-489464687 : ℚ) / 576460752303423488, (122366173 : ℚ) / 144115188075855872⟩, ⟨(-245045169 : ℚ) / 1152921504606846976, (245045169 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state36, box36⟩

end ABCFlow.Leg4Tangent.Q3
