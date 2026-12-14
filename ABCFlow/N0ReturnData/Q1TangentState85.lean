/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-213729145617 : ℚ) / 1152921504606846976, (106864573129 : ℚ) / 576460752303423488⟩, ⟨(-36713743127 : ℚ) / 576460752303423488, (1147304473 : ℚ) / 18014398509481984⟩, ⟨(-59120416759 : ℚ) / 1152921504606846976, (7390052093 : ℚ) / 144115188075855872⟩], ![⟨(-1734597162533 : ℚ) / 1152921504606846976, (867298581695 : ℚ) / 576460752303423488⟩, ⟨(-568452643587 : ℚ) / 1152921504606846976, (284226321787 : ℚ) / 576460752303423488⟩, ⟨(-228611429585 : ℚ) / 576460752303423488, (457222859183 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state85, box85⟩

end ABCFlow.N0ReturnTangent.Q1
