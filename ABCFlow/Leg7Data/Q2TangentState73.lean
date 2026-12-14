/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-15008399749 : ℚ) / 576460752303423488, (30016800893 : ℚ) / 1152921504606846976⟩, ⟨(-45586381557 : ℚ) / 1152921504606846976, (45586381571 : ℚ) / 1152921504606846976⟩, ⟨(-35093216291 : ℚ) / 1152921504606846976, (35093216293 : ℚ) / 1152921504606846976⟩], ![⟨(-37060723539 : ℚ) / 144115188075855872, (4632590465 : ℚ) / 18014398509481984⟩, ⟨(-351319965339 : ℚ) / 1152921504606846976, (175659982679 : ℚ) / 576460752303423488⟩, ⟨(-268747734223 : ℚ) / 1152921504606846976, (33593466779 : ℚ) / 144115188075855872⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state73, box73⟩

end ABCFlow.Leg7Tangent.Q2
