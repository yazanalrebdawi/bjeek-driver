import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:driver_app/src/core/theme/typography.dart';
import 'package:driver_app/src/features/trip/data/models/trip_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/dependency_injection/service_locator.dart';
import '../bloc/trip_bloc.dart';
import '../widgets/trip_page_widgets/trip_card.dart';

class AllTripPage extends StatefulWidget {
  const AllTripPage({super.key});

  @override
  State<AllTripPage> createState() => _AllTripPageState();
}

class _AllTripPageState extends State<AllTripPage> {
  @override
  void initState() {
    di<TripBloc>().add(GetMyTripsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: di<TripBloc>(),
      child: BlocConsumer<TripBloc, TripState>(
        listener: (context, state) {},
        builder: (context, state) {
          List<TripModel> tripList = BlocProvider.of<TripBloc>(
            context,
          ).tripsList;
          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              centerTitle: true,
              elevation: 0,
              leading: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(
                  CupertinoIcons.arrow_right,
                  color: AppColors.black500,
                  weight: 25.w,
                ),
              ),
              shape: const Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 1),
              ),
              title: Text('my_trips'.tr(), style: AppTextStyles.getBoldStyle()),
            ),
            body: (state is LoadingGetMyTrips)
                ? Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary500,
                      ),
                    ),
                  )
                : (state is ErrorGetMyTrips)
                ? Center(
                  child: Text(
                    state.message,
                    style: AppTextStyles.getMediumStyle(),
                  ),
                )
                : (tripList.isEmpty)
                ? Expanded(
                    child: Center(
                      child: Text(
                        'no_trips_found'.tr(),
                        style: AppTextStyles.getMediumStyle(color: Colors.black),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                      vertical: 20.h,
                      horizontal: 16.w,
                    ),
                    itemBuilder: (context, index) => TripCard(tripModel: tripList[index]),
                    separatorBuilder: (context, index) => SizedBox(height: 10.h),
                    itemCount: tripList.length,
                  ),
          );
        },
      ),
    );
  }
}
