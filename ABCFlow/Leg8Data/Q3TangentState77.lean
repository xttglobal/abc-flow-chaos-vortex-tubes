/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-32799671669 : ℚ) / 576460752303423488, (32799671745 : ℚ) / 576460752303423488⟩, ⟨(-10724521781 : ℚ) / 288230376151711744, (42898087133 : ℚ) / 1152921504606846976⟩, ⟨(-54928047985 : ℚ) / 1152921504606846976, (54928047979 : ℚ) / 1152921504606846976⟩], ![⟨(-516458115425 : ℚ) / 1152921504606846976, (516458115661 : ℚ) / 1152921504606846976⟩, ⟨(-312405465685 : ℚ) / 1152921504606846976, (156202732845 : ℚ) / 576460752303423488⟩, ⟨(-398236422999 : ℚ) / 1152921504606846976, (398236423007 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state77, box77⟩

end ABCFlow.Leg8Tangent.Q3
