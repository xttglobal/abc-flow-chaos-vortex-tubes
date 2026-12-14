/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2819627146871 : ℚ) / 1152921504606846976, (704906786359 : ℚ) / 288230376151711744⟩, ⟨(-732027126737 : ℚ) / 1152921504606846976, (732027126733 : ℚ) / 1152921504606846976⟩, ⟨(-238711389083 : ℚ) / 1152921504606846976, (238711389087 : ℚ) / 1152921504606846976⟩], ![⟨(-21195685609707 : ℚ) / 1152921504606846976, (21195685609887 : ℚ) / 1152921504606846976⟩, ⟨(-1348457307835 : ℚ) / 288230376151711744, (674228653917 : ℚ) / 144115188075855872⟩, ⟨(-865526006551 : ℚ) / 576460752303423488, (1731052013101 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state123, box123⟩

end ABCFlow.Leg3Tangent.Q2
