/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-129202781671 : ℚ) / 288230376151711744, (516811127159 : ℚ) / 1152921504606846976⟩, ⟨(-293421751791 : ℚ) / 1152921504606846976, (573089359 : ℚ) / 2251799813685248⟩, ⟨(-70544015901 : ℚ) / 576460752303423488, (8818001987 : ℚ) / 72057594037927936⟩], ![⟨(-1877189373041 : ℚ) / 576460752303423488, (3754378746861 : ℚ) / 1152921504606846976⟩, ⟨(-1841043198117 : ℚ) / 1152921504606846976, (1841043198111 : ℚ) / 1152921504606846976⟩, ⟨(-836102496849 : ℚ) / 1152921504606846976, (836102496855 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state105, box105⟩

end ABCFlow.Leg8Tangent.Q3
