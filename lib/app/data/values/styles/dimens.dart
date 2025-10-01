import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class Dimens {
  static final double zero = 0.sp;
  static final double one = 1.sp;
  static final double two = 2.sp;
  static final double three = 3.sp;
  static final double four = 4.sp;
  static final double five = 5.sp;
  static final double six = 6.sp;
  static final double seven = 7.sp;

  static final double eight = 8.sp;
  static final double nine = 9.sp;
  static final double ten = 10.sp;
  static final double eleven = 11.sp;
  static final double twelve = 12.sp;
  static final double thirteen = 13.sp;
  static final double fourteen = 14.sp;

  static final double fifteen = 15.sp;
  static final double sixteen = 16.sp;
  static final double nineteen = 19.sp;
  static final double eighteen = 18.sp;
  static final double seventeen = 17.sp;
  static final double twenty = 20.sp;
  static final double twentyTwo = 22.sp;
  static final double twentyThree = 23.sp;
  static final double twentyFour = 24.sp;
  static final double twentyFive = 25.sp;
  static final double twentySix = 26.sp;
  static final double twentyEight = 28.sp;

  static final double thirty = 30.sp;
  static final double thirtyTwo = 32.sp;
  static final double thirtyFour = 34.sp;
  static final double thirtyFive = 35.sp;
  static final double thirtyEight = 38.sp;

  static final double forty = 40.sp;
  static final double fortyOne = 41.sp;
  static final double fortyFour = 44.sp;
  static final double fortySix = 46.sp;
  static final double fortyEight = 48.sp;
  static final double fifty = 50.sp;
  static final double fiftyThree = 53.sp;
  static final double fiftyFour = 54.sp;
  static final double fiftyFive = 55.sp;
  static final double sixty = 60.sp;
  static final double sixtyFour = 64.sp;
  static final double sixtyEight = 68.sp;
  static final double seventy = 70.sp;
  static final double seventyEight = 78.sp;

  static final double eighty = 80.sp;
  static final double eightyThree = 83.sp;
  static final double eightySix = 86.sp;
  static final double ninety = 90.sp;
  static final double ninetyFour = 94.sp;

  static final double hundred = 100.sp;
  static final double hundredTwo = 102.sp;
  static final double hundredFive = 105.sp;
  static final double hundredEight = 108.sp;
  static final double hundredTen = 110.sp;
  static final double hundredFourteen = 114.sp;
  static final double oneHundredTwenty = 120.sp;
  static final double oneHundredTwentySeven = 127.sp;
  static final double hundredForty = 140.sp;
  static final double hundredFortyFive = 145.sp;
  static final double oneHundredFifty = 150.sp;
  static final double oneHundredSixty = 160.sp;
  static final double oneHundredSeventy = 170.sp;
  static final double oneHundredEightyTwo = 182.sp;
  static final double oneHundredNinety = 190.sp;
  static final double twoHundred = 200.sp;
  static final double twoHundredThirteen = 213.sp;
  static final double twoHundredTwenty = 220.sp;
  static final double twoHundredFifty = 250.sp;
  static final double twoHundredSeventy = 270.sp;
  static final double twoHundredEightyOne = 281.sp;
  static final double twoHundredNinety = 290.sp;
  static final double threeHundredThirtyOne = 331.sp;
  static final double threeHundredThirtyFive = 335.sp;
  static final double threeHundredFortyOne = 341.sp;
  static final double fourHundredEighty = 480.sp;
  static final double fiveHundred = 500.sp;

  /// >>>>>>>>>>>>>>> Box Space >>>>>>>>>>>>>>>>
  static final Widget box0 = SizedBox(height: zero);

  static Widget boxWidth(double? width) {
    return SizedBox(width: width);
  }

  static Widget boxHeight(double? height) {
    return SizedBox(height: height);
  }

  static final Widget boxH2 = SizedBox(height: two);
  static final Widget boxW6 = SizedBox(width: six);
  static final Widget boxH4 = SizedBox(height: four);
  static final Widget boxH6 = SizedBox(height: six);
  static final Widget boxH8 = SizedBox(height: eight);
  static final Widget boxH10 = SizedBox(height: ten);
  static final Widget boxH16 = SizedBox(height: sixteen);
  static final Widget boxH20 = SizedBox(height: twenty);
  static final Widget boxH24 = SizedBox(height: twentyFour);
  static final Widget boxH28 = SizedBox(height: twentyEight);
  static final Widget boxH32 = SizedBox(height: thirtyTwo);
  static final Widget boxH34 = SizedBox(height: thirtyFour);

  /// >>>>>>>Static paddings >>>>>>>.
  static const EdgeInsets edgeInsets0 = EdgeInsets.zero;
  static final EdgeInsets edgeInsets3 = EdgeInsets.all(three);
  static final EdgeInsets edgeInsets8 = EdgeInsets.all(eight);
  static final EdgeInsets edgeInsets6 = EdgeInsets.all(six);

  static final EdgeInsets edgeInsets12 = EdgeInsets.all(twelve);
  static final EdgeInsets edgeInsets14 = EdgeInsets.all(fourteen);
  static final EdgeInsets edgeInsets16 = EdgeInsets.all(sixteen);
  static final EdgeInsets edgeInsets18 = EdgeInsets.all(eighteen);

  static final EdgeInsets edgeInsets20 = EdgeInsets.all(twenty);
  static final EdgeInsets edgeInsets24 = EdgeInsets.all(twentyFour);

  static final EdgeInsets edgeInsetsSH24V10 = EdgeInsets.symmetric(
    horizontal: twentyFour,
    vertical: ten,
  );
  static final EdgeInsets edgeInsetsSH16V20 = EdgeInsets.symmetric(
    horizontal: sixteen,
    vertical: twenty,
  );
  static final EdgeInsets edgeInsetsSH8 = EdgeInsets.symmetric(
    horizontal: eight,
  );
  static final EdgeInsets edgeInsetsSH12 = EdgeInsets.symmetric(
    horizontal: twelve,
  );
  static final EdgeInsets edgeInsetsSH20 = EdgeInsets.symmetric(
    horizontal: twenty,
  );
  static final EdgeInsets edgeInsetsSH14V15 = EdgeInsets.symmetric(
    horizontal: fourteen,
    vertical: fifteen,
  );
  static final EdgeInsets edgeInsetsSH18V6 = EdgeInsets.symmetric(
    horizontal: eighteen,
    vertical: six,
  );
}
