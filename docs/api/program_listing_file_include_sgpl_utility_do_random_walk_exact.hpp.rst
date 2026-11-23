
.. _program_listing_file_include_sgpl_utility_do_random_walk_exact.hpp:

Program Listing for File do_random_walk_exact.hpp
=================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_utility_do_random_walk_exact.hpp>` (``include/sgpl/utility/do_random_walk_exact.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_UTILITY_DO_RANDOM_WALK_EXACT_HPP_INCLUDE
   #define SGPL_UTILITY_DO_RANDOM_WALK_EXACT_HPP_INCLUDE
   
   #include <cmath>
   
   #include "../debug/sgpl_assert.hpp"
   
   #include "random_sign.hpp"
   
   namespace sgpl {
   
   // random walk with n steps on a one dimensional lattice
   int do_random_walk_exact(const int num_steps) {
   
     sgpl_assert( num_steps >= 0, num_steps );
   
     int res{};
     for (int i{}; i < num_steps; ++i) res += sgpl::random_sign();
   
     return res;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_UTILITY_DO_RANDOM_WALK_EXACT_HPP_INCLUDE
