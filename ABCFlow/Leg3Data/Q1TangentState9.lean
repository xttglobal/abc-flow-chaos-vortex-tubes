/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-41227 : ℚ) / 576460752303423488, (82457 : ℚ) / 1152921504606846976⟩, ⟨(-38247 : ℚ) / 576460752303423488, (76491 : ℚ) / 1152921504606846976⟩, ⟨(-56109 : ℚ) / 1152921504606846976, (28055 : ℚ) / 576460752303423488⟩], ![⟨(-22158309 : ℚ) / 1152921504606846976, (11079155 : ℚ) / 576460752303423488⟩, ⟨(-20656073 : ℚ) / 1152921504606846976, (20656075 : ℚ) / 1152921504606846976⟩, ⟨(-3797159 : ℚ) / 288230376151711744, (7594319 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state9, box9⟩

end ABCFlow.Leg3Tangent.Q1
