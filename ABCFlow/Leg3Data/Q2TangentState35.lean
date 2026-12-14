/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-13340417 : ℚ) / 1152921504606846976, (6670183 : ℚ) / 576460752303423488⟩, ⟨(-2860055 : ℚ) / 576460752303423488, (715011 : ℚ) / 144115188075855872⟩, ⟨(-261115 : ℚ) / 144115188075855872, (261115 : ℚ) / 144115188075855872⟩], ![⟨(-2586687083 : ℚ) / 1152921504606846976, (2586687093 : ℚ) / 1152921504606846976⟩, ⟨(-928319217 : ℚ) / 1152921504606846976, (928319211 : ℚ) / 1152921504606846976⟩, ⟨(-219680119 : ℚ) / 1152921504606846976, (219680121 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state35, box35⟩

end ABCFlow.Leg3Tangent.Q2
