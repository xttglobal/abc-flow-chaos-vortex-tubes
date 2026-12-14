/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-10114341 : ℚ) / 288230376151711744, (20228581 : ℚ) / 576460752303423488⟩, ⟨(-3336013 : ℚ) / 288230376151711744, (6672007 : ℚ) / 576460752303423488⟩, ⟨(-198377 : ℚ) / 36028797018963968, (198377 : ℚ) / 36028797018963968⟩], ![⟨(-2837879951 : ℚ) / 576460752303423488, (5675759925 : ℚ) / 1152921504606846976⟩, ⟨(-1373487717 : ℚ) / 1152921504606846976, (686743859 : ℚ) / 576460752303423488⟩, ⟨(-50884357 : ℚ) / 144115188075855872, (50884357 : ℚ) / 144115188075855872⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state39, box39⟩

end ABCFlow.Leg7Tangent.Q1
