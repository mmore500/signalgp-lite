
.. _program_listing_file_include_sgpl_algorithm_slide_n.hpp:

Program Listing for File slide_n.hpp
====================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_algorithm_slide_n.hpp>` (``include/sgpl/algorithm/slide_n.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_ALGORITHM_SLIDE_N_HPP_INCLUDE
   #define SGPL_ALGORITHM_SLIDE_N_HPP_INCLUDE
   
   #include <iterator>
   
   #include "slide_to.hpp"
   
   namespace sgpl {
   
   template<typename RandomIt>
   RandomIt slide_n(RandomIt first, RandomIt last, const int amount) {
   
     const RandomIt to = (amount > 0)
       ? last + amount
       : first + amount
     ;
     return sgpl::slide_to(first, last, to);
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_ALGORITHM_SLIDE_N_HPP_INCLUDE
