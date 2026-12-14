/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-604456715077 : ℚ) / 1152921504606846976, (604456712903 : ℚ) / 1152921504606846976⟩, ⟨(-91446523135 : ℚ) / 1152921504606846976, (91446523139 : ℚ) / 1152921504606846976⟩, ⟨(-13603777099 : ℚ) / 288230376151711744, (6801888549 : ℚ) / 144115188075855872⟩], ![⟨(-4547305566091 : ℚ) / 1152921504606846976, (4547305565301 : ℚ) / 1152921504606846976⟩, ⟨(-328721812193 : ℚ) / 576460752303423488, (657443624397 : ℚ) / 1152921504606846976⟩, ⟨(-194506847531 : ℚ) / 576460752303423488, (194506847527 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state92, box92⟩

end ABCFlow.Leg8Tangent.Q2
