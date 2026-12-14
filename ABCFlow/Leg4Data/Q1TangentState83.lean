/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-7942119721 : ℚ) / 72057594037927936, (127073916843 : ℚ) / 1152921504606846976⟩, ⟨(-3245162081 : ℚ) / 72057594037927936, (25961296651 : ℚ) / 576460752303423488⟩, ⟨(-17704736631 : ℚ) / 288230376151711744, (70818946525 : ℚ) / 1152921504606846976⟩], ![⟨(-1099545541977 : ℚ) / 1152921504606846976, (549772770163 : ℚ) / 576460752303423488⟩, ⟨(-53036139095 : ℚ) / 144115188075855872, (212144556377 : ℚ) / 576460752303423488⟩, ⟨(-577733830767 : ℚ) / 1152921504606846976, (577733830773 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state83, box83⟩

end ABCFlow.Leg4Tangent.Q1
