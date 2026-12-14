/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2076443 : ℚ) / 1152921504606846976, (2076445 : ℚ) / 1152921504606846976⟩, ⟨(-1607297 : ℚ) / 1152921504606846976, (803647 : ℚ) / 576460752303423488⟩, ⟨(-160191 : ℚ) / 576460752303423488, (320381 : ℚ) / 1152921504606846976⟩], ![⟨(-454784523 : ℚ) / 1152921504606846976, (227392263 : ℚ) / 576460752303423488⟩, ⟨(-174472955 : ℚ) / 576460752303423488, (348945911 : ℚ) / 1152921504606846976⟩, ⟨(-60172179 : ℚ) / 1152921504606846976, (60172177 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state26, box26⟩

end ABCFlow.N0ReturnTangent.Q0
