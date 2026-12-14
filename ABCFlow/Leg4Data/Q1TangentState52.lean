/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-277848217 : ℚ) / 576460752303423488, (138924353 : ℚ) / 288230376151711744⟩, ⟨(-33797017 : ℚ) / 288230376151711744, (135188081 : ℚ) / 1152921504606846976⟩, ⟨(-121167887 : ℚ) / 1152921504606846976, (60583943 : ℚ) / 576460752303423488⟩], ![⟨(-6216621669 : ℚ) / 144115188075855872, (49732972101 : ℚ) / 1152921504606846976⟩, ⟨(-660159593 : ℚ) / 288230376151711744, (330079795 : ℚ) / 144115188075855872⟩, ⟨(-230052489 : ℚ) / 144115188075855872, (230052489 : ℚ) / 144115188075855872⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state52, box52⟩

end ABCFlow.Leg4Tangent.Q1
