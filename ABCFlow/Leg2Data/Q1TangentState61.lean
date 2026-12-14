/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5952163615 : ℚ) / 1152921504606846976, (5952162375 : ℚ) / 1152921504606846976⟩, ⟨(-392015489 : ℚ) / 144115188075855872, (3136123909 : ℚ) / 1152921504606846976⟩, ⟨(-3692644973 : ℚ) / 1152921504606846976, (3692644975 : ℚ) / 1152921504606846976⟩], ![⟨(-89252409873 : ℚ) / 576460752303423488, (11156551179 : ℚ) / 72057594037927936⟩, ⟨(-15366363795 : ℚ) / 576460752303423488, (7683181897 : ℚ) / 288230376151711744⟩, ⟨(-17772591529 : ℚ) / 576460752303423488, (17772591529 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state61, box61⟩

end ABCFlow.Leg2Tangent.Q1
