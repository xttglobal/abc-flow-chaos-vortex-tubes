/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-517811818659 : ℚ) / 1152921504606846976, (517811821399 : ℚ) / 1152921504606846976⟩, ⟨(-80186658223 : ℚ) / 576460752303423488, (160373316431 : ℚ) / 1152921504606846976⟩, ⟨(-33364163175 : ℚ) / 576460752303423488, (4170520397 : ℚ) / 72057594037927936⟩], ![⟨(-553779228175 : ℚ) / 144115188075855872, (2215116912625 : ℚ) / 576460752303423488⟩, ⟨(-594942741641 : ℚ) / 576460752303423488, (148735685411 : ℚ) / 144115188075855872⟩, ⟨(-467320108927 : ℚ) / 1152921504606846976, (467320108927 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state102, box102⟩

end ABCFlow.Leg2Tangent.Q2
