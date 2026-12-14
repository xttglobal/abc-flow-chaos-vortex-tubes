/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-348383381211 : ℚ) / 576460752303423488, (696766769193 : ℚ) / 1152921504606846976⟩, ⟨(-13707816133 : ℚ) / 576460752303423488, (13707816235 : ℚ) / 576460752303423488⟩, ⟨(-2632392573 : ℚ) / 288230376151711744, (10529570295 : ℚ) / 1152921504606846976⟩], ![⟨(-2795177022261 : ℚ) / 288230376151711744, (5590354046541 : ℚ) / 576460752303423488⟩, ⟨(-333917504253 : ℚ) / 1152921504606846976, (83479376091 : ℚ) / 288230376151711744⟩, ⟨(-35231942387 : ℚ) / 576460752303423488, (35231942387 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state120, box120⟩

end ABCFlow.Leg6Tangent.Q2
