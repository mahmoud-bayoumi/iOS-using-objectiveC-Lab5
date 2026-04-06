//
//  ViewController.m
//  SyncAndAsyncLab
//
//  Created by Bayoumi on 02/04/2026.
//


#import "ViewController.h"

@interface ViewController ()
@property (weak, nonatomic) IBOutlet UIWebView *webView;
@property NSURL *url;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    _url = [NSURL URLWithString:@"https://www.yahoo.com"];
}

- (IBAction)syncBtnAction:(id)sender {
    
    NSURLRequest *request = [NSURLRequest requestWithURL:_url];
    
    NSURLResponse *response = nil;
    NSError *error = nil;
    NSData *data = [NSURLConnection sendSynchronousRequest:request
                                         returningResponse:&response
                                                     error:&error];
    
    if (data) {
        [self.webView loadRequest:request];
    }
}

- (IBAction)asyncBtnAction:(id)sender {
    
     NSURLRequest *request = [NSURLRequest requestWithURL:_url];
    
    [NSURLConnection sendAsynchronousRequest:request
                                       queue:[NSOperationQueue mainQueue]
                           completionHandler:^(NSURLResponse *response,
                                               NSData *data,
                                               NSError *error) {
        
        if (data) {
            [self.webView loadRequest:request];
        }
    }];
    

}

@end
