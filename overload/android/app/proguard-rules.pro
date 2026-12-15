# vr_player -> com.kaltura.player:tvplayer pulls in androidx.work 2.7.1 / Room 2.2.5,
# which instantiate generated *_Impl database classes via reflection. R8 full mode
# (default since AGP 8) strips their no-arg constructors, crashing the app on startup
# in androidx.startup.InitializationProvider ("Failed to create an instance of WorkDatabase").
-keep class * extends androidx.room.RoomDatabase { <init>(); }
