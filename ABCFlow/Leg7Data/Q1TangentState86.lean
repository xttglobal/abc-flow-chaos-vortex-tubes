/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-302067204759 : ℚ) / 1152921504606846976, (151033600773 : ℚ) / 576460752303423488⟩, ⟨(-52676939765 : ℚ) / 576460752303423488, (105353879531 : ℚ) / 1152921504606846976⟩, ⟨(-83222235975 : ℚ) / 1152921504606846976, (83222235965 : ℚ) / 1152921504606846976⟩], ![⟨(-2405032353063 : ℚ) / 1152921504606846976, (2405032353407 : ℚ) / 1152921504606846976⟩, ⟨(-803520455483 : ℚ) / 1152921504606846976, (401760227739 : ℚ) / 576460752303423488⟩, ⟨(-317038699493 : ℚ) / 576460752303423488, (634077398993 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state86, box86⟩

end ABCFlow.Leg7Tangent.Q1
