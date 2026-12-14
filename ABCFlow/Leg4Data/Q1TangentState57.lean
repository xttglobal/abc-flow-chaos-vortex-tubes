/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1983523631 : ℚ) / 1152921504606846976, (1983525689 : ℚ) / 1152921504606846976⟩, ⟨(-775199967 : ℚ) / 1152921504606846976, (96899997 : ℚ) / 144115188075855872⟩, ⟨(-315143947 : ℚ) / 576460752303423488, (315143947 : ℚ) / 576460752303423488⟩], ![⟨(-113532526715 : ℚ) / 1152921504606846976, (56766262043 : ℚ) / 576460752303423488⟩, ⟨(-9242694901 : ℚ) / 1152921504606846976, (9242694891 : ℚ) / 1152921504606846976⟩, ⟨(-3539121871 : ℚ) / 576460752303423488, (7078243743 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state57, box57⟩

end ABCFlow.Leg4Tangent.Q1
