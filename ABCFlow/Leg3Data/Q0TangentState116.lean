/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-738036130879 : ℚ) / 1152921504606846976, (369018065323 : ℚ) / 576460752303423488⟩, ⟨(-138546592551 : ℚ) / 288230376151711744, (277093185107 : ℚ) / 576460752303423488⟩, ⟨(-140085574385 : ℚ) / 576460752303423488, (70042787199 : ℚ) / 288230376151711744⟩], ![⟨(-5675503334047 : ℚ) / 1152921504606846976, (177359479215 : ℚ) / 36028797018963968⟩, ⟨(-4088078596325 : ℚ) / 1152921504606846976, (2044039298157 : ℚ) / 576460752303423488⟩, ⟨(-2027730498355 : ℚ) / 1152921504606846976, (1013865249171 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state116, box116⟩

end ABCFlow.Leg3Tangent.Q0
