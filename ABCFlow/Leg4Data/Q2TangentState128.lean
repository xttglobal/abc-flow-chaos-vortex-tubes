/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5753169130135 : ℚ) / 1152921504606846976, (5753169130303 : ℚ) / 1152921504606846976⟩, ⟨(-777286617021 : ℚ) / 1152921504606846976, (194321654255 : ℚ) / 288230376151711744⟩, ⟨(-221505448397 : ℚ) / 1152921504606846976, (221505448399 : ℚ) / 1152921504606846976⟩], ![⟨(-39184002654525 : ℚ) / 1152921504606846976, (39184002654953 : ℚ) / 1152921504606846976⟩, ⟨(-5176430229821 : ℚ) / 1152921504606846976, (2588215114903 : ℚ) / 576460752303423488⟩, ⟨(-1449339393073 : ℚ) / 1152921504606846976, (1449339393065 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state128, box128⟩

end ABCFlow.Leg4Tangent.Q2
