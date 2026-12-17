//
// Created by Razvan Lung(long1eu) on 2019-02-15.
// Copyright (c) 2019 The Chromium Authors. All rights reserved.
//

#import "EventPermissionStrategy.h"

#if PERMISSION_EVENTS | PERMISSION_EVENTS_FULL_ACCESS | PERMISSION_REMINDERS

@implementation EventPermissionStrategy {
    EKEventStore *_eventStore;
}

- (PermissionStatus)checkPermissionStatus:(PermissionGroup)permission {
    return [EventPermissionStrategy permissionStatus:permission];
}

- (void)checkServiceStatus:(PermissionGroup)permission completionHandler:(ServiceStatusHandler)completionHandler {
    completionHandler(ServiceStatusNotApplicable);
}

- (void)requestPermission:(PermissionGroup)permission completionHandler:(PermissionStatusHandler)completionHandler errorHandler:(PermissionErrorHandler)errorHandler {
    PermissionStatus permissionStatus = [self checkPermissionStatus:permission];
    NSLog(@"[EventPermissionStrategy] requestPermission: %lu, current status: %lu", (unsigned long)permission, (unsigned long)permissionStatus);
    
    if (permissionStatus != PermissionStatusDenied) {
        NSLog(@"[EventPermissionStrategy] Status is not Denied, returning early.");
        completionHandler(permissionStatus);
        return;
    }

    if (permission == PermissionGroupCalendar || permission == PermissionGroupCalendarFullAccess) {
        if (@available(iOS 17.0, macOS 14.0, *)) {
            #if !PERMISSION_EVENTS_FULL_ACCESS
            NSLog(@"[EventPermissionStrategy] PERMISSION_EVENTS_FULL_ACCESS not defined");
            completionHandler(PermissionStatusDenied);
            return;
            #endif
        } else {
            #if !PERMISSION_EVENTS
            NSLog(@"[EventPermissionStrategy] PERMISSION_EVENTS not defined");
            completionHandler(PermissionStatusDenied);
            return;
            #endif
        }
    } else if (permission == PermissionGroupCalendarWriteOnly) {
        #if !PERMISSION_EVENTS && !PERMISSION_EVENTS_FULL_ACCESS
        completionHandler(PermissionStatusDenied);
        return;
        #endif
    } else if (permission == PermissionGroupReminders) {
        #if !PERMISSION_REMINDERS
        NSLog(@"[EventPermissionStrategy] PERMISSION_REMINDERS not defined");
        completionHandler(PermissionStatusDenied);
        return;
        #endif
    }

    _eventStore = [[EKEventStore alloc] init];
    NSLog(@"[EventPermissionStrategy] EKEventStore allocated: %@", _eventStore);

    if (@available(iOS 17.0, macOS 14.0, *)) {
        NSLog(@"[EventPermissionStrategy] Using macOS 14+ API");
        if (permission == PermissionGroupCalendar || permission == PermissionGroupCalendarFullAccess) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[NSApplication sharedApplication] activateIgnoringOtherApps:YES];
                [_eventStore requestFullAccessToEventsWithCompletion:^(BOOL granted, NSError *error) {
                    NSLog(@"[EventPermissionStrategy] requestFullAccessToEvents completed. Granted: %d, Error: %@", granted, error);
                    if (granted) {
                        completionHandler(PermissionStatusGranted);
                    } else {
                        completionHandler(PermissionStatusPermanentlyDenied);
                    }
                }];
            });
        } else if (permission == PermissionGroupCalendarWriteOnly) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[NSApplication sharedApplication] activateIgnoringOtherApps:YES];
                [_eventStore requestWriteOnlyAccessToEventsWithCompletion:^(BOOL granted, NSError *error) {
                    if (granted) {
                        completionHandler(PermissionStatusGranted);
                    } else {
                        completionHandler(PermissionStatusPermanentlyDenied);
                    }
                }];
            });
        } else if (permission == PermissionGroupReminders) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[NSApplication sharedApplication] activateIgnoringOtherApps:YES];
                [_eventStore requestFullAccessToRemindersWithCompletion:^(BOOL granted, NSError *error) {
                    NSLog(@"[EventPermissionStrategy] requestFullAccessToReminders completed. Granted: %d, Error: %@", granted, error);
                    if (granted) {
                        completionHandler(PermissionStatusGranted);
                    } else {
                        completionHandler(PermissionStatusPermanentlyDenied);
                    }
                }];
            });
        }
    } else {
        NSLog(@"[EventPermissionStrategy] Using legacy API");
        EKEntityType entityType = [EventPermissionStrategy getEntityType:permission];

        dispatch_async(dispatch_get_main_queue(), ^{
            [[NSApplication sharedApplication] activateIgnoringOtherApps:YES];
            [_eventStore requestAccessToEntityType:entityType completion:^(BOOL granted, NSError *error) {
                NSLog(@"[EventPermissionStrategy] requestAccessToEntityType completed. Granted: %d, Error: %@", granted, error);
                if (granted) {
                    completionHandler(PermissionStatusGranted);
                } else {
                    completionHandler(PermissionStatusPermanentlyDenied);
                }
            }];
        });
    }

}

+ (PermissionStatus)permissionStatus:(PermissionGroup)permission {
    EKEntityType entityType = [EventPermissionStrategy getEntityType:permission];
    EKAuthorizationStatus status = [EKEventStore authorizationStatusForEntityType:entityType];

    if (@available(iOS 17.0, macOS 14.0, *)) {
        switch (status) {
            case EKAuthorizationStatusNotDetermined:
                return PermissionStatusDenied;
            case EKAuthorizationStatusRestricted:
                return PermissionStatusRestricted;
            case EKAuthorizationStatusDenied:
                return PermissionStatusPermanentlyDenied;
            case EKAuthorizationStatusFullAccess:
                return PermissionStatusGranted;
            case EKAuthorizationStatusWriteOnly:
                if (permission == PermissionGroupCalendarWriteOnly) {
                    return PermissionStatusGranted;
                }
                return PermissionStatusDenied;
        }
    } else {
        switch (status) {
            case EKAuthorizationStatusNotDetermined:
                return PermissionStatusDenied;
            case EKAuthorizationStatusRestricted:
                return PermissionStatusRestricted;
            case EKAuthorizationStatusDenied:
                return PermissionStatusPermanentlyDenied;
            case EKAuthorizationStatusAuthorized:
                return PermissionStatusGranted;
            case EKAuthorizationStatusWriteOnly:
                //not available on iOS 16 and below 
                break;
        }
    }
    

    
    return PermissionStatusDenied;
}

+ (EKEntityType)getEntityType:(PermissionGroup)permission {
    if (permission == PermissionGroupReminders) {
        return EKEntityTypeReminder;
    }

    return EKEntityTypeEvent;
}

@end

#else

@implementation EventPermissionStrategy
@end

#endif
