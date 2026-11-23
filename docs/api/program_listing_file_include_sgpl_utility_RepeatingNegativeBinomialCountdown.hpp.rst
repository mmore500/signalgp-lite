
.. _program_listing_file_include_sgpl_utility_RepeatingNegativeBinomialCountdown.hpp:

Program Listing for File RepeatingNegativeBinomialCountdown.hpp
===============================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_utility_RepeatingNegativeBinomialCountdown.hpp>` (``include/sgpl/utility/RepeatingNegativeBinomialCountdown.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_UTILITY_REPEATINGNEGATIVEBINOMIALCOUNTDOWN_HPP_INCLUDE
   #define SGPL_UTILITY_REPEATINGNEGATIVEBINOMIALCOUNTDOWN_HPP_INCLUDE
   
   #include <cassert>
   
   #include "../../../third-party/conduit/include/uit_emp/math/Distribution.hpp"
   
   #include "MemoizeCtor.hpp"
   #include "ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   class RepeatingNegativeBinomialCountdown {
   
     size_t remaining_count{};
   
     double p;
     size_t n;
   
   public:
   
     RepeatingNegativeBinomialCountdown(
       double p_,
       size_t n_=1
     ) : p(p_)
     , n(n_)
     { TestAndStep(); }
   
     bool TestAndStep() {
       const bool res = !remaining_count;
   
       if (!remaining_count) {
         auto& distn = sgpl::MemoizeCtor<uit_emp::NegativeBinomial>::lookup(p, n);
         remaining_count = distn.PickRandom( sgpl::tlrand.Get() );
       }
   
       assert(remaining_count);
       --remaining_count;
   
       return res;
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_UTILITY_REPEATINGNEGATIVEBINOMIALCOUNTDOWN_HPP_INCLUDE
