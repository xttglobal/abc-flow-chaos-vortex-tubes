/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2881681857793 : ℚ) / 576460752303423488, (5763363716177 : ℚ) / 1152921504606846976⟩, ⟨(-751772067385 : ℚ) / 1152921504606846976, (751772067383 : ℚ) / 1152921504606846976⟩, ⟨(-205510736909 : ℚ) / 1152921504606846976, (102755368453 : ℚ) / 576460752303423488⟩], ![⟨(-37492396924327 : ℚ) / 1152921504606846976, (37492396922507 : ℚ) / 1152921504606846976⟩, ⟨(-149846084847 : ℚ) / 36028797018963968, (4795074715097 : ℚ) / 1152921504606846976⟩, ⟨(-1289865293303 : ℚ) / 1152921504606846976, (322466323325 : ℚ) / 288230376151711744⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state127, box127⟩

end ABCFlow.N0ReturnTangent.Q3
