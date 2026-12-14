/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-844629533943 : ℚ) / 1152921504606846976, (844629531035 : ℚ) / 1152921504606846976⟩, ⟨(-110239858031 : ℚ) / 1152921504606846976, (110239858037 : ℚ) / 1152921504606846976⟩, ⟨(-38639125647 : ℚ) / 576460752303423488, (77278251291 : ℚ) / 1152921504606846976⟩], ![⟨(-6295165749015 : ℚ) / 1152921504606846976, (6295165747957 : ℚ) / 1152921504606846976⟩, ⟨(-745347694405 : ℚ) / 1152921504606846976, (186336923603 : ℚ) / 288230376151711744⟩, ⟨(-505833259571 : ℚ) / 1152921504606846976, (505833259563 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state98, box98⟩

end ABCFlow.Leg8Tangent.Q2
