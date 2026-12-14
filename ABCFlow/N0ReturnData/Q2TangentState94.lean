/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-160161103585 : ℚ) / 288230376151711744, (160161102639 : ℚ) / 288230376151711744⟩, ⟨(-77651686401 : ℚ) / 1152921504606846976, (38825843201 : ℚ) / 576460752303423488⟩, ⟨(-54412960797 : ℚ) / 1152921504606846976, (13603240199 : ℚ) / 288230376151711744⟩], ![⟨(-2581523683143 : ℚ) / 576460752303423488, (5163047367703 : ℚ) / 1152921504606846976⟩, ⟨(-148114912159 : ℚ) / 288230376151711744, (592459648633 : ℚ) / 1152921504606846976⟩, ⟨(-410820331843 : ℚ) / 1152921504606846976, (410820331845 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state94, box94⟩

end ABCFlow.N0ReturnTangent.Q2
