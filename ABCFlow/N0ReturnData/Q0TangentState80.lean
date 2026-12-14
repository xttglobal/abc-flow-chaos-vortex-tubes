/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-46142438739 : ℚ) / 576460752303423488, (92284877433 : ℚ) / 1152921504606846976⟩, ⟨(-643917993 : ℚ) / 18014398509481984, (643917993 : ℚ) / 18014398509481984⟩, ⟨(-63479150867 : ℚ) / 1152921504606846976, (15869787715 : ℚ) / 288230376151711744⟩], ![⟨(-378743776595 : ℚ) / 576460752303423488, (757487553373 : ℚ) / 1152921504606846976⟩, ⟨(-159744171219 : ℚ) / 576460752303423488, (159744171219 : ℚ) / 576460752303423488⟩, ⟨(-490945375277 : ℚ) / 1152921504606846976, (30684085955 : ℚ) / 72057594037927936⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state80, box80⟩

end ABCFlow.N0ReturnTangent.Q0
