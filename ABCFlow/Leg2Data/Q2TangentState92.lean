/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-234844286401 : ℚ) / 576460752303423488, (117422143879 : ℚ) / 288230376151711744⟩, ⟨(-2193930463 : ℚ) / 36028797018963968, (70205774803 : ℚ) / 1152921504606846976⟩, ⟨(-42054174639 : ℚ) / 1152921504606846976, (21027087323 : ℚ) / 576460752303423488⟩], ![⟨(-4111730171323 : ℚ) / 1152921504606846976, (513966271397 : ℚ) / 144115188075855872⟩, ⟨(-585139946549 : ℚ) / 1152921504606846976, (585139946559 : ℚ) / 1152921504606846976⟩, ⟨(-174205870155 : ℚ) / 576460752303423488, (348411740305 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state92, box92⟩

end ABCFlow.Leg2Tangent.Q2
