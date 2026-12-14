/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-2190218609 : ℚ) / 1152921504606846976, (1095109209 : ℚ) / 576460752303423488⟩, ⟨(-97007833 : ℚ) / 1152921504606846976, (97007835 : ℚ) / 1152921504606846976⟩, ⟨(-95508565 : ℚ) / 1152921504606846976, (95508561 : ℚ) / 1152921504606846976⟩], ![⟨(-8189948319 : ℚ) / 144115188075855872, (65519586603 : ℚ) / 1152921504606846976⟩, ⟨(-2389440267 : ℚ) / 1152921504606846976, (2389440267 : ℚ) / 1152921504606846976⟩, ⟨(-1179139729 : ℚ) / 576460752303423488, (589569865 : ℚ) / 288230376151711744⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state61, box61⟩

end ABCFlow.Leg6Tangent.Q3
