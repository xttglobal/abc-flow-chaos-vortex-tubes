/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-80066233 : ℚ) / 576460752303423488, (80066231 : ℚ) / 576460752303423488⟩, ⟨(-33708993 : ℚ) / 576460752303423488, (67417987 : ℚ) / 1152921504606846976⟩, ⟨(-85308787 : ℚ) / 1152921504606846976, (21327195 : ℚ) / 288230376151711744⟩], ![⟨(-4716280961 : ℚ) / 1152921504606846976, (589535119 : ℚ) / 144115188075855872⟩, ⟨(-2019412149 : ℚ) / 1152921504606846976, (504853035 : ℚ) / 288230376151711744⟩, ⟨(-2647421629 : ℚ) / 1152921504606846976, (2647421623 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state43, box43⟩

end ABCFlow.Leg6Tangent.Q0
