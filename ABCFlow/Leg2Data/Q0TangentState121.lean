/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-294467830083 : ℚ) / 144115188075855872, (1177871320159 : ℚ) / 576460752303423488⟩, ⟨(-435099742967 : ℚ) / 576460752303423488, (54387467871 : ℚ) / 72057594037927936⟩, ⟨(-296201304373 : ℚ) / 1152921504606846976, (296201304381 : ℚ) / 1152921504606846976⟩], ![⟨(-4141108624563 : ℚ) / 288230376151711744, (4141108624617 : ℚ) / 288230376151711744⟩, ⟨(-2997578310887 : ℚ) / 576460752303423488, (5995156621791 : ℚ) / 1152921504606846976⟩, ⟨(-501986015889 : ℚ) / 288230376151711744, (501986015895 : ℚ) / 288230376151711744⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state121, box121⟩

end ABCFlow.Leg2Tangent.Q0
