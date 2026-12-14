/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-201587497763 : ℚ) / 576460752303423488, (50396874379 : ℚ) / 144115188075855872⟩, ⟨(-40387817815 : ℚ) / 144115188075855872, (323102542529 : ℚ) / 1152921504606846976⟩, ⟨(-30971208361 : ℚ) / 144115188075855872, (247769666881 : ℚ) / 1152921504606846976⟩], ![⟨(-356877693395 : ℚ) / 144115188075855872, (713755387459 : ℚ) / 288230376151711744⟩, ⟨(-1000362343717 : ℚ) / 576460752303423488, (2000724687435 : ℚ) / 1152921504606846976⟩, ⟨(-1452066621871 : ℚ) / 1152921504606846976, (1452066621877 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state108, box108⟩

end ABCFlow.Leg8Tangent.Q0
