/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-32429704149 : ℚ) / 576460752303423488, (64859408083 : ℚ) / 1152921504606846976⟩, ⟨(-21103997815 : ℚ) / 576460752303423488, (42207995625 : ℚ) / 1152921504606846976⟩, ⟨(-27121893053 : ℚ) / 576460752303423488, (54243786101 : ℚ) / 1152921504606846976⟩], ![⟨(-254511554699 : ℚ) / 576460752303423488, (254511555299 : ℚ) / 576460752303423488⟩, ⟨(-76547512885 : ℚ) / 288230376151711744, (306190051549 : ℚ) / 1152921504606846976⟩, ⟨(-24483776699 : ℚ) / 72057594037927936, (24483776699 : ℚ) / 72057594037927936⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state77, box77⟩

end ABCFlow.Leg8Tangent.Q0
