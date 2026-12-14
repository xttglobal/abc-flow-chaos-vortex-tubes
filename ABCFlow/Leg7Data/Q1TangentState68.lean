/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-18674984127 : ℚ) / 1152921504606846976, (18674980257 : ℚ) / 1152921504606846976⟩, ⟨(-663448083 : ℚ) / 36028797018963968, (10615169321 : ℚ) / 576460752303423488⟩, ⟨(-9555422957 : ℚ) / 576460752303423488, (2388855739 : ℚ) / 144115188075855872⟩], ![⟨(-132206972797 : ℚ) / 576460752303423488, (264413945995 : ℚ) / 1152921504606846976⟩, ⟨(-82989213357 : ℚ) / 576460752303423488, (165978426719 : ℚ) / 1152921504606846976⟩, ⟨(-74295256525 : ℚ) / 576460752303423488, (148590513055 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state68, box68⟩

end ABCFlow.Leg7Tangent.Q1
