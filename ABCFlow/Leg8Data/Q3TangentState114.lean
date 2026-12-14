/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-323456160673 : ℚ) / 576460752303423488, (646912321553 : ℚ) / 1152921504606846976⟩, ⟨(-753288525771 : ℚ) / 1152921504606846976, (753288525757 : ℚ) / 1152921504606846976⟩, ⟨(-490419953413 : ℚ) / 1152921504606846976, (245209976689 : ℚ) / 576460752303423488⟩], ![⟨(-4150627448457 : ℚ) / 1152921504606846976, (518828431097 : ℚ) / 144115188075855872⟩, ⟨(-4530342300555 : ℚ) / 1152921504606846976, (1132585575143 : ℚ) / 288230376151711744⟩, ⟨(-2883052641845 : ℚ) / 1152921504606846976, (720763160467 : ℚ) / 288230376151711744⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state114, box114⟩

end ABCFlow.Leg8Tangent.Q3
