//
//  HomePageController.m
//  ModelShop
//
//  Created by Alex Yiu on 10/6/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "HomePageController.h"
#import "LoginViewController.h"

@interface HomePageController ()

@end

@implementation HomePageController

@synthesize mUIScrollVIEW1;

- (void)viewDidLoad {
    [super viewDidLoad];
   [mUIScrollVIEW1 setScrollEnabled:YES];
    [mUIScrollVIEW1 setContentSize:CGSizeMake(320, 800)];
    [_mUIScrollView2 setScrollEnabled:YES];
    [_mUIScrollView2 setContentSize:CGSizeMake(2000,204 )];

    // Do any additional setup after loading the view, typically from a nib.
}
- (IBAction)mlogin:(id)sender {
    UIAlertController * alert=   [UIAlertController
                                  alertControllerWithTitle:@"Login"
                                  message:@"Enter Username and password"
                                  preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* ok = [UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault
                                               handler:^(UIAlertAction * action) {
                                                   NSString *msg=[NSString stringWithFormat:@"name=%@ , pw=%@",mUsername.text,mPassWord.text];
                                                   NSLog(@"%@",msg);
                              _mlogin.titleLabel.text=@"logout";
                                               }];
    UIAlertAction* cancel = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleDefault
                                                   handler:^(UIAlertAction * action) {
                                                       [alert dismissViewControllerAnimated:YES completion:nil];
                                                   }];
    
    [alert addAction:ok];
    [alert addAction:cancel];
    
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.placeholder = @"Username";
        mUsername=textField;
    }];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.placeholder = @"Password";
        textField.secureTextEntry = YES;
        mPassWord=textField;

    }];
    
    [self presentViewController:alert animated:YES completion:nil];

}



- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


@end
