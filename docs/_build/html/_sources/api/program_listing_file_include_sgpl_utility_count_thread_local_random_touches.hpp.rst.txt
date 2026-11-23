
.. _program_listing_file_include_sgpl_utility_count_thread_local_random_touches.hpp:

Program Listing for File count_thread_local_random_touches.hpp
==============================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_utility_count_thread_local_random_touches.hpp>` (``include/sgpl/utility/count_thread_local_random_touches.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_UTILITY_COUNT_THREAD_LOCAL_RANDOM_TOUCHES_HPP_INCLUDE
   #define SGPL_UTILITY_COUNT_THREAD_LOCAL_RANDOM_TOUCHES_HPP_INCLUDE
   
   #include <algorithm>
   #include <cstddef>
   #include <functional>
   
   #include "../../../third-party/conduit/include/uit_emp/math/Random.hpp"
   #include "../../../third-party/conduit/include/uit_emp/math/random_utils.hpp"
   
   #include "ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   size_t count_thread_local_random_touches(const std::function<void()> routine) {
   
     return uit_emp::CountRngTouches( [routine]( uit_emp::Random& rand ){
       std::swap( sgpl::tlrand.Get(), rand );
       routine();
       std::swap( sgpl::tlrand.Get(), rand );
     } );
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_UTILITY_COUNT_THREAD_LOCAL_RANDOM_TOUCHES_HPP_INCLUDE
