/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-740917296187 : ℚ) / 1152921504606846976, (740917296425 : ℚ) / 1152921504606846976⟩, ⟨(-700964548423 : ℚ) / 1152921504606846976, (350482274213 : ℚ) / 576460752303423488⟩, ⟨(-393260885585 : ℚ) / 1152921504606846976, (196630442789 : ℚ) / 576460752303423488⟩], ![⟨(-5003418306827 : ℚ) / 1152921504606846976, (2501709153039 : ℚ) / 576460752303423488⟩, ⟨(-4504175776383 : ℚ) / 1152921504606846976, (4504175776377 : ℚ) / 1152921504606846976⟩, ⟨(-619178079665 : ℚ) / 288230376151711744, (2476712318657 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state115, box115⟩

end ABCFlow.N0ReturnTangent.Q3
