/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-399183744203 : ℚ) / 1152921504606846976, (399183746763 : ℚ) / 1152921504606846976⟩, ⟨(-285755550061 : ℚ) / 1152921504606846976, (71438887517 : ℚ) / 288230376151711744⟩, ⟨(-197137289199 : ℚ) / 1152921504606846976, (49284322301 : ℚ) / 288230376151711744⟩], ![⟨(-202149591517 : ℚ) / 72057594037927936, (3234393461041 : ℚ) / 1152921504606846976⟩, ⟨(-498311752045 : ℚ) / 288230376151711744, (498311752043 : ℚ) / 288230376151711744⟩, ⟨(-1298207167497 : ℚ) / 1152921504606846976, (1298207167499 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state109, box109⟩

end ABCFlow.Leg4Tangent.Q1
