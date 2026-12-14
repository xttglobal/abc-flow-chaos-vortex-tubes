/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-71007962807 : ℚ) / 1152921504606846976, (8875995351 : ℚ) / 144115188075855872⟩, ⟨(-34308418431 : ℚ) / 1152921504606846976, (34308418431 : ℚ) / 1152921504606846976⟩, ⟨(-26531241731 : ℚ) / 576460752303423488, (53062483465 : ℚ) / 1152921504606846976⟩], ![⟨(-638331901053 : ℚ) / 1152921504606846976, (319165950277 : ℚ) / 576460752303423488⟩, ⟨(-144658380637 : ℚ) / 576460752303423488, (289316761277 : ℚ) / 1152921504606846976⟩, ⟨(-446086760573 : ℚ) / 1152921504606846976, (446086760565 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state79, box79⟩

end ABCFlow.Leg2Tangent.Q3
