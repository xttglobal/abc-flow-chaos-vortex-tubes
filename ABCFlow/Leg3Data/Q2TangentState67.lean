/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-10714587607 : ℚ) / 1152921504606846976, (10714585947 : ℚ) / 1152921504606846976⟩, ⟨(-6021237741 : ℚ) / 576460752303423488, (6021237737 : ℚ) / 576460752303423488⟩, ⟨(-1360919587 : ℚ) / 144115188075855872, (10887356697 : ℚ) / 1152921504606846976⟩], ![⟨(-191971697293 : ℚ) / 1152921504606846976, (23996462187 : ℚ) / 144115188075855872⟩, ⟨(-13825418677 : ℚ) / 144115188075855872, (110603349411 : ℚ) / 1152921504606846976⟩, ⟨(-49702796733 : ℚ) / 576460752303423488, (99405593467 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state67, box67⟩

end ABCFlow.Leg3Tangent.Q2
