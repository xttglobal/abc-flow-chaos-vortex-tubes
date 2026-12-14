/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-192020702025 : ℚ) / 1152921504606846976, (48005175437 : ℚ) / 288230376151711744⟩, ⟨(-41020288311 : ℚ) / 576460752303423488, (82040576623 : ℚ) / 1152921504606846976⟩, ⟨(-95883774467 : ℚ) / 1152921504606846976, (47941887231 : ℚ) / 576460752303423488⟩], ![⟨(-384992454155 : ℚ) / 288230376151711744, (769984908811 : ℚ) / 576460752303423488⟩, ⟨(-78532446295 : ℚ) / 144115188075855872, (39266223147 : ℚ) / 72057594037927936⟩, ⟨(-733165385741 : ℚ) / 1152921504606846976, (22911418305 : ℚ) / 36028797018963968⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state83, box83⟩

end ABCFlow.Leg7Tangent.Q3
