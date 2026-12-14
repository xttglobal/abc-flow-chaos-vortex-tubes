/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-38001441 : ℚ) / 576460752303423488, (19000723 : ℚ) / 288230376151711744⟩, ⟨(-61963023 : ℚ) / 1152921504606846976, (61963047 : ℚ) / 1152921504606846976⟩, ⟨(-19746189 : ℚ) / 576460752303423488, (4936547 : ℚ) / 144115188075855872⟩], ![⟨(-525151723 : ℚ) / 288230376151711744, (1050303447 : ℚ) / 576460752303423488⟩, ⟨(-900131719 : ℚ) / 576460752303423488, (1800263439 : ℚ) / 1152921504606846976⟩, ⟨(-1210831149 : ℚ) / 1152921504606846976, (605415575 : ℚ) / 576460752303423488⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state37, box37⟩

end ABCFlow.Leg6Tangent.Q3
