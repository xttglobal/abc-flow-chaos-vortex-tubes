/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-618627670253 : ℚ) / 1152921504606846976, (618627667519 : ℚ) / 1152921504606846976⟩, ⟨(-97286068171 : ℚ) / 576460752303423488, (194572136327 : ℚ) / 1152921504606846976⟩, ⟨(-81710285967 : ℚ) / 1152921504606846976, (40855142987 : ℚ) / 576460752303423488⟩], ![⟨(-5146355101389 : ℚ) / 1152921504606846976, (5146355099989 : ℚ) / 1152921504606846976⟩, ⟨(-1390126568373 : ℚ) / 1152921504606846976, (1390126568413 : ℚ) / 1152921504606846976⟩, ⟨(-34397083739 : ℚ) / 72057594037927936, (550353339809 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state104, box104⟩

end ABCFlow.Leg4Tangent.Q0
