/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-365369354135 : ℚ) / 576460752303423488, (730738705675 : ℚ) / 1152921504606846976⟩, ⟨(-44898211935 : ℚ) / 576460752303423488, (22449105969 : ℚ) / 288230376151711744⟩, ⟨(-62135845647 : ℚ) / 1152921504606846976, (15533961411 : ℚ) / 288230376151711744⟩], ![⟨(-5488355819133 : ℚ) / 1152921504606846976, (5488355818189 : ℚ) / 1152921504606846976⟩, ⟨(-79997883583 : ℚ) / 144115188075855872, (319991534337 : ℚ) / 576460752303423488⟩, ⟨(-219159773827 : ℚ) / 576460752303423488, (219159773823 : ℚ) / 576460752303423488⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state94, box94⟩

end ABCFlow.Leg8Tangent.Q2
