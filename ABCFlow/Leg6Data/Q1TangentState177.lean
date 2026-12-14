/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State177
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box177 : Fin 2 → JetChecker.Box := ![![⟨(-431091490911 : ℚ) / 144115188075855872, (3448731929207 : ℚ) / 1152921504606846976⟩, ⟨(-2602783831925 : ℚ) / 1152921504606846976, (2602783831971 : ℚ) / 1152921504606846976⟩, ⟨(-661497697651 : ℚ) / 288230376151711744, (2645990790641 : ℚ) / 1152921504606846976⟩], ![⟨(-10814689024373 : ℚ) / 576460752303423488, (2703672255847 : ℚ) / 144115188075855872⟩, ⟨(-13143964657781 : ℚ) / 1152921504606846976, (13143964657761 : ℚ) / 1152921504606846976⟩, ⟨(-6502252637997 : ℚ) / 576460752303423488, (3251126318989 : ℚ) / 288230376151711744⟩]]

def state177 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state177, box177⟩

end ABCFlow.Leg6Tangent.Q1
