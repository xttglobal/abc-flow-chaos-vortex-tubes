/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-4583794695 : ℚ) / 576460752303423488, (9167586317 : ℚ) / 1152921504606846976⟩, ⟨(-615599957 : ℚ) / 144115188075855872, (4924799641 : ℚ) / 1152921504606846976⟩, ⟨(-5717645833 : ℚ) / 1152921504606846976, (5717645833 : ℚ) / 1152921504606846976⟩], ![⟨(-7347234471 : ℚ) / 36028797018963968, (235111503195 : ℚ) / 1152921504606846976⟩, ⟨(-44090904925 : ℚ) / 1152921504606846976, (44090904929 : ℚ) / 1152921504606846976⟩, ⟨(-25174076783 : ℚ) / 576460752303423488, (50348153569 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state62, box62⟩

end ABCFlow.Leg7Tangent.Q0
