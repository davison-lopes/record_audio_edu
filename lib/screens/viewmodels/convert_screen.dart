
import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';


class ConvertPage extends StatefulWidget {
  const ConvertPage({Key? key}) : super(key: key);

  @override
  State<ConvertPage> createState() => _ConvertPageState();
}

class _ConvertPageState extends State<ConvertPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title:  const Text("Sound Record", style:
          TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 80,),
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft:  Radius.circular(200.0),
                  bottomRight: Radius.circular(200.0),
                ),
                color: AppColors.secondaryColor
            ),
            child: Column(

              children: [
                const SizedBox(height: 80,),
                Image.asset("assets/image/convert.png",),
              ],
            ),),
          const SizedBox(height: 20,),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('Convert format to', textAlign: TextAlign.left, style: TextStyle(

                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.primaryColorBlured,
                ),
                ),
              ),

              SizedBox(height: 15,),
              Padding(

                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('Input media file.', style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.primaryColorBlured,
                ),),
              ),

              SizedBox(height: 15,),





            ],
          ),
        ],
      ),
    );

  }

  }

