/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-152579772555 : ℚ) / 1152921504606846976, (76289886319 : ℚ) / 576460752303423488⟩, ⟨(-64448764799 : ℚ) / 1152921504606846976, (503505975 : ℚ) / 9007199254740992⟩, ⟨(-76951423673 : ℚ) / 1152921504606846976, (76951423675 : ℚ) / 1152921504606846976⟩], ![⟨(-579873540499 : ℚ) / 576460752303423488, (1159747081555 : ℚ) / 1152921504606846976⟩, ⟨(-466342996635 : ℚ) / 1152921504606846976, (466342996621 : ℚ) / 1152921504606846976⟩, ⟨(-555973789415 : ℚ) / 1152921504606846976, (555973789433 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state82, box82⟩

end ABCFlow.Leg8Tangent.Q1
