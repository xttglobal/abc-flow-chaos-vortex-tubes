/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-2646330196693 : ℚ) / 576460752303423488, (2646330196691 : ℚ) / 576460752303423488⟩, ⟨(-382535360169 : ℚ) / 576460752303423488, (765070720315 : ℚ) / 1152921504606846976⟩, ⟨(-215829413093 : ℚ) / 1152921504606846976, (215829413083 : ℚ) / 1152921504606846976⟩], ![⟨(-17133808249001 : ℚ) / 576460752303423488, (17133808249183 : ℚ) / 576460752303423488⟩, ⟨(-1214112362091 : ℚ) / 288230376151711744, (4856449448385 : ℚ) / 1152921504606846976⟩, ⟨(-1348073988127 : ℚ) / 1152921504606846976, (674036994067 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state126, box126⟩

end ABCFlow.N0ReturnTangent.Q0
