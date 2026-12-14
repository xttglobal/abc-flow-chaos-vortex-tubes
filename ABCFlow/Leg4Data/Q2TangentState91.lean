/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-50736217491 : ℚ) / 144115188075855872, (202944870039 : ℚ) / 576460752303423488⟩, ⟨(-10106535821 : ℚ) / 144115188075855872, (10106535821 : ℚ) / 144115188075855872⟩, ⟨(-49551829491 : ℚ) / 1152921504606846976, (49551829493 : ℚ) / 1152921504606846976⟩], ![⟨(-1737161156753 : ℚ) / 576460752303423488, (3474322313851 : ℚ) / 1152921504606846976⟩, ⟨(-659119509557 : ℚ) / 1152921504606846976, (659119509567 : ℚ) / 1152921504606846976⟩, ⟨(-403063978883 : ℚ) / 1152921504606846976, (100765994719 : ℚ) / 288230376151711744⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state91, box91⟩

end ABCFlow.Leg4Tangent.Q2
