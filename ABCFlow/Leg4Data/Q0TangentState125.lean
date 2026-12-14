/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-121199057761 : ℚ) / 36028797018963968, (969592461701 : ℚ) / 288230376151711744⟩, ⟨(-225677810503 : ℚ) / 288230376151711744, (902711242049 : ℚ) / 1152921504606846976⟩, ⟨(-296126265631 : ℚ) / 1152921504606846976, (296126265653 : ℚ) / 1152921504606846976⟩], ![⟨(-6584879633507 : ℚ) / 288230376151711744, (13169759266737 : ℚ) / 576460752303423488⟩, ⟨(-5997941940603 : ℚ) / 1152921504606846976, (2998970970275 : ℚ) / 576460752303423488⟩, ⟨(-483638086805 : ℚ) / 288230376151711744, (483638086795 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state125, box125⟩

end ABCFlow.Leg4Tangent.Q0
