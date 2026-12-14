/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State152
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box152 : Fin 2 → JetChecker.Box := ![![⟨(-1464846417395 : ℚ) / 576460752303423488, (2929692841557 : ℚ) / 1152921504606846976⟩, ⟨(-293123818335 : ℚ) / 1152921504606846976, (9160119325 : ℚ) / 36028797018963968⟩, ⟨(-34819169731 : ℚ) / 288230376151711744, (34819169733 : ℚ) / 288230376151711744⟩], ![⟨(-15155381568083 : ℚ) / 576460752303423488, (30310763129153 : ℚ) / 1152921504606846976⟩, ⟨(-233444357403 : ℚ) / 144115188075855872, (933777429591 : ℚ) / 576460752303423488⟩, ⟨(-845121273331 : ℚ) / 1152921504606846976, (845121273327 : ℚ) / 1152921504606846976⟩]]

def state152 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state152, box152⟩

end ABCFlow.Leg6Tangent.Q1
