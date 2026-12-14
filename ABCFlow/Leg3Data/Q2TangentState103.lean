/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-440703107251 : ℚ) / 1152921504606846976, (220351552205 : ℚ) / 576460752303423488⟩, ⟨(-164691418725 : ℚ) / 1152921504606846976, (41172854679 : ℚ) / 288230376151711744⟩, ⟨(-69574520925 : ℚ) / 1152921504606846976, (69574520925 : ℚ) / 1152921504606846976⟩], ![⟨(-4016093421023 : ℚ) / 1152921504606846976, (2008046710665 : ℚ) / 576460752303423488⟩, ⟨(-647075054185 : ℚ) / 576460752303423488, (1294150108363 : ℚ) / 1152921504606846976⟩, ⟨(-257793005037 : ℚ) / 576460752303423488, (257793005037 : ℚ) / 576460752303423488⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state103, box103⟩

end ABCFlow.Leg3Tangent.Q2
