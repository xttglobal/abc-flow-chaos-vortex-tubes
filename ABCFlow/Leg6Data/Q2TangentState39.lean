/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-24544251 : ℚ) / 288230376151711744, (98177003 : ℚ) / 1152921504606846976⟩, ⟨(-70366599 : ℚ) / 1152921504606846976, (35183295 : ℚ) / 576460752303423488⟩, ⟨(-49611957 : ℚ) / 1152921504606846976, (49611953 : ℚ) / 1152921504606846976⟩], ![⟨(-349090679 : ℚ) / 144115188075855872, (2792725437 : ℚ) / 1152921504606846976⟩, ⟨(-1036847163 : ℚ) / 576460752303423488, (129605895 : ℚ) / 72057594037927936⟩, ⟨(-766051315 : ℚ) / 576460752303423488, (1532102629 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state39, box39⟩

end ABCFlow.Leg6Tangent.Q2
