/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2964877 : ℚ) / 144115188075855872, (5929761 : ℚ) / 288230376151711744⟩, ⟨(-13902329 : ℚ) / 1152921504606846976, (13902345 : ℚ) / 1152921504606846976⟩, ⟨(-83803 : ℚ) / 9007199254740992, (10726783 : ℚ) / 1152921504606846976⟩], ![⟨(-426767013 : ℚ) / 1152921504606846976, (213383509 : ℚ) / 576460752303423488⟩, ⟨(-277098997 : ℚ) / 1152921504606846976, (277098999 : ℚ) / 1152921504606846976⟩, ⟨(-119648145 : ℚ) / 576460752303423488, (59824073 : ℚ) / 288230376151711744⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state28, box28⟩

end ABCFlow.Leg6Tangent.Q3
