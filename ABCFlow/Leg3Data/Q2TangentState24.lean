/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-605619 : ℚ) / 576460752303423488, (37851 : ℚ) / 36028797018963968⟩, ⟨(-485085 : ℚ) / 576460752303423488, (485079 : ℚ) / 576460752303423488⟩, ⟨(-92377 : ℚ) / 576460752303423488, (184755 : ℚ) / 1152921504606846976⟩], ![⟨(-314358723 : ℚ) / 1152921504606846976, (314358733 : ℚ) / 1152921504606846976⟩, ⟨(-31433971 : ℚ) / 144115188075855872, (62867941 : ℚ) / 288230376151711744⟩, ⟨(-43679909 : ℚ) / 1152921504606846976, (21839955 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state24, box24⟩

end ABCFlow.Leg3Tangent.Q2
