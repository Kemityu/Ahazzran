import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';

class Conte extends StatelessWidget {
  String titre;
  bool like;
  Conte({super.key, required this.titre,  required this.like});

  @override
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.all(5),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 10, top: 10, right: 10, bottom: 13),
                      width: 150,
                      height: 200,
                      decoration: BoxDecoration(
                          color: UtilsColors.myBlueS,
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                          boxShadow: [
                            BoxShadow(
                                color: UtilsColors.black40,
                                offset: Offset(0, 2),
                                blurRadius: 10)
                          ]),
                      child: Column(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 90,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(7)),
                              color: UtilsColors.backgroundColor,
                            ),
                          ),
                          SizedBox(
                            height: 7,
                          ),
                          Expanded(
                              child: Container(
                            child: Column(
                              children: [
                                Expanded(child: Text(
                                  this.titre,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    color: UtilsColors.white,
                                    fontSize: 16,
                                  ),
                                )),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Icon(
                                          like ? Icons.favorite : Icons.favorite_border,
                                          color: UtilsColors.white,
                                        ),
                                        SizedBox(width: 5,),
                                        Icon(
                                          Icons.lock,
                                          color: UtilsColors.white,
                                        ),
                                      ],
                                    )
                              ],
                            ),
                          ))
                        ],
                      ),
                    )
                  ],
                ),
              );
  }
}