import 'package:flutter/material.dart';

extension PaddingExtension on Widget {
  Widget paddingAll({required double val}) {
    return Padding(
      padding: EdgeInsets.all(val),
      child: this,
    );
  }

  Widget paddingHorizontal({required double val}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: val),
      child: this,
    );
  }

  Widget paddingVertical({required double val}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: val),
      child: this,
    );
  }

  Widget paddingSymmetric({required double val}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: val, horizontal: val),
      child: this,
    );
  }

  Widget paddingSymmetricXY({required double horizontal, required double vertical}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: vertical, horizontal: horizontal),
      child: this,
    );
  }

  Widget paddingOnlyBottom({required double val}) {
    return Padding(
      padding: EdgeInsets.only(bottom: val),
      child: this,
    );
  }

  Widget paddingOnlyTop({required double val}) {
    return Padding(
      padding: EdgeInsets.only(top: val),
      child: this,
    );
  }

  Widget paddingOnlyLeft({required double val}) {
    return Padding(
      padding: EdgeInsets.only(left: val),
      child: this,
    );
  }

  Widget paddingOnlyRight({required double val}) {
    return Padding(
      padding: EdgeInsets.only(right: val),
      child: this,
    );
  }
}
