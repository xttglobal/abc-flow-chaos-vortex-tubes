/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-70958760251 : ℚ) / 288230376151711744, (70958760367 : ℚ) / 288230376151711744⟩, ⟨(-39861660917 : ℚ) / 144115188075855872, (318893287343 : ℚ) / 1152921504606846976⟩, ⟨(-282887130797 : ℚ) / 1152921504606846976, (141443565385 : ℚ) / 576460752303423488⟩], ![⟨(-1205491590229 : ℚ) / 576460752303423488, (1205491589639 : ℚ) / 576460752303423488⟩, ⟨(-2415143908063 : ℚ) / 1152921504606846976, (2415143908081 : ℚ) / 1152921504606846976⟩, ⟨(-2060280341979 : ℚ) / 1152921504606846976, (1030140170967 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state111, box111⟩

end ABCFlow.Leg3Tangent.Q3
