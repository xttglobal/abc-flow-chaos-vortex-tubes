/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-222309734113 : ℚ) / 576460752303423488, (55577433601 : ℚ) / 144115188075855872⟩, ⟨(-254818626349 : ℚ) / 1152921504606846976, (254818626359 : ℚ) / 1152921504606846976⟩, ⟨(-61809699249 : ℚ) / 576460752303423488, (123619398495 : ℚ) / 1152921504606846976⟩], ![⟨(-1732430806987 : ℚ) / 576460752303423488, (1732430806069 : ℚ) / 576460752303423488⟩, ⟨(-1712858456051 : ℚ) / 1152921504606846976, (1712858456047 : ℚ) / 1152921504606846976⟩, ⟨(-98094551937 : ℚ) / 144115188075855872, (784756415495 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state105, box105⟩

end ABCFlow.N0ReturnTangent.Q3
