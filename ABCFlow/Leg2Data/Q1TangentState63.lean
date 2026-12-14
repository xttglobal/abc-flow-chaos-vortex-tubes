/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-4221684635 : ℚ) / 576460752303423488, (4221684017 : ℚ) / 576460752303423488⟩, ⟨(-3032605543 : ℚ) / 576460752303423488, (6065211083 : ℚ) / 1152921504606846976⟩, ⟨(-397811329 : ℚ) / 72057594037927936, (3182490633 : ℚ) / 576460752303423488⟩], ![⟨(-199171643993 : ℚ) / 1152921504606846976, (24896455389 : ℚ) / 144115188075855872⟩, ⟨(-1734261893 : ℚ) / 36028797018963968, (55496380573 : ℚ) / 1152921504606846976⟩, ⟨(-28833438717 : ℚ) / 576460752303423488, (28833438717 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state63, box63⟩

end ABCFlow.Leg2Tangent.Q1
