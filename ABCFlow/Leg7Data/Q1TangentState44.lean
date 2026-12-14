/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-15335227 : ℚ) / 144115188075855872, (30670343 : ℚ) / 288230376151711744⟩, ⟨(-28400415 : ℚ) / 1152921504606846976, (110939 : ℚ) / 4503599627370496⟩, ⟨(-19261551 : ℚ) / 1152921504606846976, (9630775 : ℚ) / 576460752303423488⟩], ![⟨(-13676119397 : ℚ) / 1152921504606846976, (13676119443 : ℚ) / 1152921504606846976⟩, ⟨(-1665418715 : ℚ) / 1152921504606846976, (1665418717 : ℚ) / 1152921504606846976⟩, ⟨(-681053111 : ℚ) / 1152921504606846976, (85131639 : ℚ) / 144115188075855872⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state44, box44⟩

end ABCFlow.Leg7Tangent.Q1
