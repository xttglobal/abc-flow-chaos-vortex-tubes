/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-172268790459 : ℚ) / 288230376151711744, (86134394819 : ℚ) / 144115188075855872⟩, ⟨(-39961234393 : ℚ) / 576460752303423488, (79922468773 : ℚ) / 1152921504606846976⟩, ⟨(-14495329413 : ℚ) / 288230376151711744, (28990658831 : ℚ) / 576460752303423488⟩], ![⟨(-2930331466875 : ℚ) / 576460752303423488, (5860662932071 : ℚ) / 1152921504606846976⟩, ⟨(-319763552643 : ℚ) / 576460752303423488, (639527105319 : ℚ) / 1152921504606846976⟩, ⟨(-114715867049 : ℚ) / 288230376151711744, (458863468171 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state96, box96⟩

end ABCFlow.Leg4Tangent.Q0
