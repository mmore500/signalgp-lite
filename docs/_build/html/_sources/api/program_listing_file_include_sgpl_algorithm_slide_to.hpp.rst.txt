
.. _program_listing_file_include_sgpl_algorithm_slide_to.hpp:

Program Listing for File slide_to.hpp
=====================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_algorithm_slide_to.hpp>` (``include/sgpl/algorithm/slide_to.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_ALGORITHM_SLIDE_TO_HPP_INCLUDE
   #define SGPL_ALGORITHM_SLIDE_TO_HPP_INCLUDE
   
   #include <algorithm>
   #include <cassert>
   
   namespace sgpl {
   
   template<typename RandomIt>
   RandomIt slide_to(const RandomIt first, const RandomIt last, const RandomIt to) {
   
     assert( first <= last );
   
     // adapted from https://youtu.be/W2tWOdzgXHA?t=778
     // slide backward
     if (to < first) {
       std::rotate(to, first, last);
       return to;
     }
     // slide forward
     else if (last < to) return std::rotate(first, last, to);
     // slide inside selected window
     else return first;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_ALGORITHM_SLIDE_TO_HPP_INCLUDE
