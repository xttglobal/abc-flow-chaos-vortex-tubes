/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-368510780507 : ℚ) / 1152921504606846976, (368510780375 : ℚ) / 1152921504606846976⟩, ⟨(-76676969351 : ℚ) / 1152921504606846976, (38338484677 : ℚ) / 576460752303423488⟩, ⟨(-46209210305 : ℚ) / 1152921504606846976, (46209210299 : ℚ) / 1152921504606846976⟩], ![⟨(-2974681870459 : ℚ) / 1152921504606846976, (2974681870995 : ℚ) / 1152921504606846976⟩, ⟨(-591734466535 : ℚ) / 1152921504606846976, (295867233267 : ℚ) / 576460752303423488⟩, ⟨(-355889876097 : ℚ) / 1152921504606846976, (177944938049 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state89, box89⟩

end ABCFlow.N0ReturnTangent.Q0
