/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-321249005 : ℚ) / 144115188075855872, (321248829 : ℚ) / 144115188075855872⟩, ⟨(-137829199 : ℚ) / 144115188075855872, (1102633581 : ℚ) / 1152921504606846976⟩, ⟨(-461303891 : ℚ) / 576460752303423488, (922607785 : ℚ) / 1152921504606846976⟩], ![⟨(-131926457745 : ℚ) / 1152921504606846976, (131926457097 : ℚ) / 1152921504606846976⟩, ⟨(-3109157003 : ℚ) / 288230376151711744, (12436628011 : ℚ) / 1152921504606846976⟩, ⟨(-9985141529 : ℚ) / 1152921504606846976, (9985141523 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state58, box58⟩

end ABCFlow.Leg4Tangent.Q0
