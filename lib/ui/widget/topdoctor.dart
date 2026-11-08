import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class TopDocdor extends StatelessWidget {
  final String textone;
  final String texttow;
  final String textThree;
  final String textFour;
  final String textFive;
  final String textSix;
  final IconData? icon;

  final ImageProvider<Object>? backgroundImage;
  const TopDocdor({
    super.key,
    required this.textone,
    required this.texttow,
    required this.textThree,
    required this.textFour,
    required this.textFive,
    required this.textSix,
    this.icon,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Center(
        child: Container(
          height: 225,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15), color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      textone,
                      style: AppStyle.textThree,
                    ),
                    Text(
                      texttow,
                      style: AppStyle.bodylineTow,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color.fromARGB(255, 233, 211, 17),
                          size: 15,
                        ),
                        Icon(icon,
                            size: 13,
                            color: const Color.fromARGB(255, 233, 211, 17)),
                        Icon(icon,
                            size: 15,
                            color: const Color.fromARGB(255, 233, 211, 17)),
                        Icon(icon,
                            size: 15,
                            color: const Color.fromARGB(255, 233, 211, 17)),
                        Icon(icon,
                            size: 15,
                            color: const Color.fromARGB(255, 233, 211, 17)),
                        Icon(icon,
                            size: 15,
                            color: const Color.fromARGB(255, 233, 211, 17)),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      textThree,
                      style: AppStyle.bodylineTow,
                    ),
                    Text(
                      textFour,
                      style: AppStyle.textThree,
                    ),
                    const SizedBox(
                      height: 13,
                    ),
                    Text(
                      textFive,
                      style: AppStyle.bodylineTow,
                    ),
                    Text(
                      textSix,
                      style: AppStyle.textThree,
                    )
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 40),
                child: CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.white,
                    backgroundImage: backgroundImage),
              )
            ],
          ),
        ),
      ),
    );
  }
}
