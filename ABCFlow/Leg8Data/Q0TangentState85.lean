/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-241063423551 : ℚ) / 1152921504606846976, (30132927889 : ℚ) / 144115188075855872⟩, ⟨(-41849055481 : ℚ) / 576460752303423488, (83698110965 : ℚ) / 1152921504606846976⟩, ⟨(-16971446847 : ℚ) / 288230376151711744, (8485723423 : ℚ) / 144115188075855872⟩], ![⟨(-910417529507 : ℚ) / 576460752303423488, (1820835061403 : ℚ) / 1152921504606846976⟩, ⟨(-604021426163 : ℚ) / 1152921504606846976, (151005356541 : ℚ) / 288230376151711744⟩, ⟨(-489414725309 : ℚ) / 1152921504606846976, (244707362655 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state85, box85⟩

end ABCFlow.Leg8Tangent.Q0
