/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-706806007 : ℚ) / 1152921504606846976, (353403001 : ℚ) / 576460752303423488⟩, ⟨(-66800733 : ℚ) / 1152921504606846976, (66800729 : ℚ) / 1152921504606846976⟩, ⟨(-57275319 : ℚ) / 576460752303423488, (114550633 : ℚ) / 1152921504606846976⟩], ![⟨(-21412633185 : ℚ) / 1152921504606846976, (10706316565 : ℚ) / 576460752303423488⟩, ⟨(-2023441523 : ℚ) / 1152921504606846976, (15808137 : ℚ) / 9007199254740992⟩, ⟨(-3532089735 : ℚ) / 1152921504606846976, (1766044871 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state53, box53⟩

end ABCFlow.Leg6Tangent.Q1
