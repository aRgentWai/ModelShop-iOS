//
//  MGViewController.m
//  ModelShop
//
//  Created by Alex Yiu on 13/6/2017.
//  Copyright © 2017年 Alex Yiu. All rights reserved.
//

#import "MGViewController.h"

@interface MGViewController ()

@end

@implementation MGViewController
@synthesize mUIScrollViewMG;

- (void)viewDidLoad {
    [super viewDidLoad];
    [mUIScrollViewMG setScrollEnabled:YES];
    [mUIScrollViewMG setContentSize:CGSizeMake(290, 1200)];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
