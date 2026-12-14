/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2362267 : ℚ) / 1152921504606846976, (295283 : ℚ) / 144115188075855872⟩, ⟨(-1784059 : ℚ) / 1152921504606846976, (892031 : ℚ) / 576460752303423488⟩, ⟨(-371131 : ℚ) / 1152921504606846976, (185565 : ℚ) / 576460752303423488⟩], ![⟨(-68323913 : ℚ) / 144115188075855872, (546591293 : ℚ) / 1152921504606846976⟩, ⟨(-406395647 : ℚ) / 1152921504606846976, (203197819 : ℚ) / 576460752303423488⟩, ⟨(-70851307 : ℚ) / 1152921504606846976, (70851307 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state27, box27⟩

end ABCFlow.Leg2Tangent.Q3
