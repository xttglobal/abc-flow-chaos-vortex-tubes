/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-4138546702217 : ℚ) / 1152921504606846976, (2069273350803 : ℚ) / 576460752303423488⟩, ⟨(-612720870613 : ℚ) / 1152921504606846976, (76590108829 : ℚ) / 144115188075855872⟩, ⟨(-43528172271 : ℚ) / 288230376151711744, (174112689099 : ℚ) / 1152921504606846976⟩], ![⟨(-15492482807485 : ℚ) / 576460752303423488, (968280175529 : ℚ) / 36028797018963968⟩, ⟨(-4494566281583 : ℚ) / 1152921504606846976, (140455196299 : ℚ) / 36028797018963968⟩, ⟨(-628213399193 : ℚ) / 576460752303423488, (628213399189 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state126, box126⟩

end ABCFlow.Leg3Tangent.Q0
