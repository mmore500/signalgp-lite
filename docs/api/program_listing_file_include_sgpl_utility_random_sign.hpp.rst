
.. _program_listing_file_include_sgpl_utility_random_sign.hpp:

Program Listing for File random_sign.hpp
========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_utility_random_sign.hpp>` (``include/sgpl/utility/random_sign.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_UTILITY_RANDOM_SIGN_HPP_INCLUDE
   #define SGPL_UTILITY_RANDOM_SIGN_HPP_INCLUDE
   
   #include "ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   int random_sign(const double p_positive=0.5){
     return sgpl::tlrand.Get().P(p_positive) ? 1 : -1;
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_UTILITY_RANDOM_SIGN_HPP_INCLUDE
