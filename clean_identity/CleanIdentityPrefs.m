#import "CleanIdentityPrefs.h"

@implementation CleanIdentityPrefs
+ (void)load {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults registerDefaults:@{
        @"cleanidentity_hide_comment_usernames": @NO,
        @"cleanidentity_hide_all_avatars": @NO,
        @"cleanidentity_hide_video_usernames": @NO,
        @"cleanidentity_hide_music_disc": @NO
    }];
}
+ (BOOL)hideAllAvatars {
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"cleanidentity_hide_all_avatars"];
}
+ (BOOL)hideCommentAvatars { return [self hideAllAvatars]; }
+ (BOOL)hideVideoAvatars { return [self hideAllAvatars]; }
+ (BOOL)hideCommentUsernames {
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"cleanidentity_hide_comment_usernames"];
}
+ (BOOL)hideVideoUsernames {
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"cleanidentity_hide_video_usernames"];
}
+ (BOOL)hideMusicDisc {
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"cleanidentity_hide_music_disc"];
}
@end
