#include "AppDelegate.h"
#include "GeneratedPluginRegistrant.h"
#import "GoogleMaps/GoogleMaps.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
  NSString *mapsKey = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"GMSApiKey"];
  if (mapsKey.length > 0) { [GMSServices provideAPIKey:mapsKey]; }
  [GeneratedPluginRegistrant registerWithRegistry:self];
  return [super application:application didFinishLaunchingWithOptions:launchOptions];
}
@end