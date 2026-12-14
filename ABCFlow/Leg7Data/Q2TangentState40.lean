/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-50732749 : ℚ) / 1152921504606846976, (50732903 : ℚ) / 1152921504606846976⟩, ⟨(-1925191 : ℚ) / 144115188075855872, (15401559 : ℚ) / 1152921504606846976⟩, ⟨(-7899907 : ℚ) / 1152921504606846976, (7899905 : ℚ) / 1152921504606846976⟩], ![⟨(-3402313809 : ℚ) / 576460752303423488, (6804627777 : ℚ) / 1152921504606846976⟩, ⟨(-718356811 : ℚ) / 576460752303423488, (718356825 : ℚ) / 576460752303423488⟩, ⟨(-452497271 : ℚ) / 1152921504606846976, (452497271 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state40, box40⟩

end ABCFlow.Leg7Tangent.Q2
